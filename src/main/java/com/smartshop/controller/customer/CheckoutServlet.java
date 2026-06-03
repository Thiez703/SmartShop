package com.smartshop.controller.customer;

import com.smartshop.dao.impl.AddressDAOImpl;
import com.smartshop.dao.impl.CartDAOImpl;
import com.smartshop.dao.impl.OrderDAOImpl;
import com.smartshop.dao.impl.UserDAOImpl;
import com.smartshop.dao.interfaces.AddressDAO;
import com.smartshop.dao.interfaces.CartDAO;
import com.smartshop.dao.interfaces.OrderDAO;
import com.smartshop.dao.interfaces.UserDAO;
import com.smartshop.entity.*;
import com.smartshop.util.EmailUtil;
import com.smartshop.util.NotificationUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private final CartDAO    cartDAO    = new CartDAOImpl();
    private final AddressDAO addressDAO = new AddressDAOImpl();
    private final OrderDAO   orderDAO   = new OrderDAOImpl();
    private final UserDAO    userDAO    = new UserDAOImpl();

    // ── GET: hiển thị trang checkout ────────────────────────────────
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");

        String[] selectedIds    = req.getParameterValues("selectedItems");
        List<CartItem> allItems = cartDAO.findCartItemsByUserId(sessionUser.getId());
        List<CartItem> cartItems = filterSelected(allItems, selectedIds);

        if (cartItems.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        long cartTotal = calcTotal(cartItems);
        List<Address> addresses = addressDAO.findByUserId(sessionUser.getId());

        req.setAttribute("cartItems",   cartItems);
        req.setAttribute("cartTotal",   cartTotal);
        req.setAttribute("addresses",   addresses);
        req.setAttribute("selectedIds", selectedIds);
        req.getRequestDispatcher("/WEB-INF/views/customer/checkout.jsp").forward(req, resp);
    }

    // ── POST: đặt hàng ───────────────────────────────────────────────
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");

        // Bước 1: Lấy giỏ hàng — chỉ item được chọn
        String[] selectedIds     = req.getParameterValues("selectedItems");
        List<CartItem> allItems  = cartDAO.findCartItemsByUserId(sessionUser.getId());
        List<CartItem> cartItems = filterSelected(allItems, selectedIds);
        List<Long> selectedCartItemIds = cartItems.stream()
                .map(CartItem::getId).collect(Collectors.toList());
        if (cartItems.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        // Bước 2: Xác định địa chỉ giao hàng
        Address address = resolveAddress(req, sessionUser);
        if (address == null) {
            List<Address> addresses = addressDAO.findByUserId(sessionUser.getId());
            req.setAttribute("cartItems",   cartItems);
            req.setAttribute("cartTotal",   calcTotal(cartItems));
            req.setAttribute("addresses",   addresses);
            req.setAttribute("selectedIds", selectedIds);
            req.setAttribute("errorMsg",    "Vui lòng chọn hoặc nhập địa chỉ giao hàng.");
            req.getRequestDispatcher("/WEB-INF/views/customer/checkout.jsp").forward(req, resp);
            return;
        }

        // Bước 3: Tạo Order + OrderDetails
        long totalPrice = calcTotal(cartItems);

        Order order = new Order();
        order.setUser(sessionUser);
        order.setAddress(address);
        order.setTotalPrice(totalPrice);
        order.setStatus(OrderStatus.PENDING);

        List<OrderDetail> details = new ArrayList<>();
        for (CartItem ci : cartItems) {
            OrderDetail d = new OrderDetail();
            d.setOrder(order);
            d.setProduct(ci.getProduct());
            d.setProductName(ci.getProduct().getName()); // snapshot tên SP
            d.setQuantity(ci.getQuantity());
            d.setPrice(ci.getProduct().getPrice());      // snapshot giá tại thời điểm đặt
            details.add(d);
        }
        order.setOrderDetails(details);

        // Bước 4: Lưu đơn hàng (trừ stock + xóa cart trong cùng transaction)
        Order saved = orderDAO.save(order, selectedCartItemIds);

        // Bước 5: Gửi email xác nhận đặt hàng (async)
        EmailUtil.sendOrderPlaced(
                sessionUser.getEmail(),
                sessionUser.getFullname(),
                saved.getId(),
                saved.getTotalPrice());

        // Bước 6: Gửi thông báo in-app
        NotificationUtil.send(sessionUser,
                "ORDER_PLACED",
                "Đặt hàng thành công",
                "Đơn hàng #" + saved.getId() + " đã được đặt thành công. Cảm ơn bạn!",
                "/orders/detail?id=" + saved.getId());

        List<User> admins = userDAO.findAdmins();
        for (User admin : admins) {
            NotificationUtil.send(admin,
                    "NEW_ORDER_ADMIN",
                    "Đơn hàng mới",
                    "Khách hàng " + sessionUser.getFullname() + " vừa đặt đơn hàng #" + saved.getId(),
                    "/admin/orders");
        }

        // Bước 7: Redirect sang trang thành công
        resp.sendRedirect(req.getContextPath() + "/order-success?id=" + saved.getId());
    }

    // ── Helpers ──────────────────────────────────────────────────────

    private long calcTotal(List<CartItem> items) {
        return items.stream()
                .mapToLong(ci -> ci.getProduct().getPrice() * ci.getQuantity())
                .sum();
    }

    /** Lọc cart items theo selectedIds; nếu không chọn gì thì trả về tất cả (fallback Mua ngay). */
    private List<CartItem> filterSelected(List<CartItem> all, String[] selectedIds) {
        if (selectedIds == null || selectedIds.length == 0) return all;
        Set<Long> selectedSet = Arrays.stream(selectedIds)
                .map(Long::parseLong)
                .collect(Collectors.toSet());
        return all.stream()
                .filter(ci -> selectedSet.contains(ci.getId()))
                .collect(Collectors.toList());
    }

    /**
     * Trả về Address entity để gắn vào đơn hàng.
     * Ưu tiên địa chỉ đã có (addressId), nếu không thì tạo mới từ form.
     */
    private Address resolveAddress(HttpServletRequest req, User user) {
        String addressIdParam = req.getParameter("addressId");
        if (addressIdParam != null && !addressIdParam.isEmpty()) {
            try {
                Address stub = new Address();
                stub.setId(Long.parseLong(addressIdParam));
                stub.setUser(user);
                return stub;
            } catch (NumberFormatException ignored) { }
        }

        String fullname  = req.getParameter("newFullname");
        String phone     = req.getParameter("newPhone");
        String province  = req.getParameter("newProvince");
        String district  = req.getParameter("newDistrict");
        String detail    = req.getParameter("newDetail");

        if (isBlank(fullname) || isBlank(phone) || isBlank(province)
                || isBlank(district) || isBlank(detail)) {
            return null;
        }

        Address newAddr = new Address();
        newAddr.setUser(user);
        newAddr.setFullname(fullname.trim());
        newAddr.setPhone(phone.trim());
        newAddr.setProvince(province.trim());
        newAddr.setDistrict(district.trim());
        newAddr.setDetail(detail.trim());
        newAddr.setDefault(false);
        return addressDAO.save(newAddr);
    }

    private boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }
}
