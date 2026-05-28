package com.smartshop.controller.customer;

import com.smartshop.dao.impl.AddressDAOImpl;
import com.smartshop.dao.impl.CartDAOImpl;
import com.smartshop.dao.impl.OrderDAOImpl;
import com.smartshop.dao.interfaces.AddressDAO;
import com.smartshop.dao.interfaces.CartDAO;
import com.smartshop.dao.interfaces.OrderDAO;
import com.smartshop.entity.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private final CartDAO    cartDAO    = new CartDAOImpl();
    private final AddressDAO addressDAO = new AddressDAOImpl();
    private final OrderDAO   orderDAO   = new OrderDAOImpl();

    // ── GET: hiển thị trang checkout ────────────────────────────────
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");

        List<CartItem> cartItems = cartDAO.findCartItemsByUserId(sessionUser.getId());
        if (cartItems.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        BigDecimal cartTotal = calcTotal(cartItems);
        List<Address> addresses = addressDAO.findByUserId(sessionUser.getId());

        req.setAttribute("cartItems",  cartItems);
        req.setAttribute("cartTotal",  cartTotal);
        req.setAttribute("addresses",  addresses);
        req.getRequestDispatcher("/WEB-INF/views/customer/checkout.jsp").forward(req, resp);
    }

    // ── POST: đặt hàng ───────────────────────────────────────────────
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");

        // Bước 1: Lấy giỏ hàng
        List<CartItem> cartItems = cartDAO.findCartItemsByUserId(sessionUser.getId());
        if (cartItems.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        // Bước 2: Xác định địa chỉ giao hàng
        Address address = resolveAddress(req, sessionUser);
        if (address == null) {
            // Không có địa chỉ → quay lại checkout với thông báo lỗi
            List<Address> addresses = addressDAO.findByUserId(sessionUser.getId());
            req.setAttribute("cartItems",  cartItems);
            req.setAttribute("cartTotal",  calcTotal(cartItems));
            req.setAttribute("addresses",  addresses);
            req.setAttribute("errorMsg",   "Vui lòng chọn hoặc nhập địa chỉ giao hàng.");
            req.getRequestDispatcher("/WEB-INF/views/customer/checkout.jsp").forward(req, resp);
            return;
        }

        // Bước 3: Tạo Order + OrderDetails
        BigDecimal totalPrice = calcTotal(cartItems);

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
            d.setQuantity(ci.getQuantity());
            d.setPrice(ci.getProduct().getPrice()); // snapshot giá tại thời điểm đặt
            details.add(d);
        }
        order.setOrderDetails(details);

        // Bước 4: Lưu đơn hàng
        Order saved = orderDAO.save(order);

        // Bước 5: Xóa giỏ hàng
        cartDAO.clearByUserId(sessionUser.getId());

        // Bước 6: Redirect sang trang thành công
        resp.sendRedirect(req.getContextPath() + "/order-success?id=" + saved.getId());
    }

    // ── Helpers ──────────────────────────────────────────────────────

    private BigDecimal calcTotal(List<CartItem> items) {
        return items.stream()
                .map(ci -> ci.getProduct().getPrice().multiply(BigDecimal.valueOf(ci.getQuantity())))
                .reduce(BigDecimal.ZERO, BigDecimal::add);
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
                return stub; // OrderDAO.save() sẽ dùng em.getReference() → chỉ cần ID
            } catch (NumberFormatException ignored) { }
        }

        // Tạo địa chỉ mới từ form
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
