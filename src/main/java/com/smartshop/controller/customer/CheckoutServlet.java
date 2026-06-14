package com.smartshop.controller.customer;

import com.smartshop.dao.AddressDAO;
import com.smartshop.dao.CartDAO;
import com.smartshop.dao.OrderDAO;
import com.smartshop.dao.UserDAO;
import com.smartshop.entity.*;
import com.smartshop.util.EmailUtil;
import com.smartshop.util.NotificationUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.*;
import java.util.stream.Collectors;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private final CartDAO cartDAO = new CartDAO();
    private final AddressDAO addressDAO = new AddressDAO();
    private final OrderDAO orderDAO = new OrderDAO();
    private final UserDAO userDAO = new UserDAO();

    // ── GET: hiển thị trang checkout ────────────────────────────────
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");

        String[] selectedIds = req.getParameterValues("selectedItems");
        List<CartItem> allItems = cartDAO.findCartItemsByUserId(sessionUser.getId());
        List<CartItem> cartItems = filterSelected(allItems, selectedIds);

        if (cartItems.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        long cartTotal = calcTotal(cartItems);
        List<Address> addresses = addressDAO.findByUserId(sessionUser.getId());

        req.setAttribute("cartItems", cartItems);
        req.setAttribute("cartTotal", cartTotal);
        req.setAttribute("addresses", addresses);
        req.setAttribute("selectedIds", selectedIds);
        req.getRequestDispatcher("/WEB-INF/views/customer/checkout/checkout.jsp").forward(req, resp);
    }

    // ── POST: đặt hàng ───────────────────────────────────────────────
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");
        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");

        // Bước 1: Lấy giỏ hàng — chỉ item được chọn
        String[] selectedIds = req.getParameterValues("selectedItems");
        List<CartItem> allItems = cartDAO.findCartItemsByUserId(sessionUser.getId());
        List<CartItem> cartItems = filterSelected(allItems, selectedIds);
        List<Long> selectedCartItemIds = cartItems.stream()
                .map(cartItem -> cartItem.getId()).collect(Collectors.toList());
        if (cartItems.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        // Bước 2: Xác định địa chỉ giao hàng
        Address address = resolveAddress(req, sessionUser);
        if (address == null) {
            List<Address> addresses = addressDAO.findByUserId(sessionUser.getId());
            req.setAttribute("cartItems", cartItems);
            req.setAttribute("cartTotal", calcTotal(cartItems));
            req.setAttribute("addresses", addresses);
            req.setAttribute("selectedIds", selectedIds);
            req.setAttribute("errorMsg", "Vui lòng chọn hoặc nhập địa chỉ giao hàng.");
            req.getRequestDispatcher("/WEB-INF/views/customer/checkout/checkout.jsp").forward(req, resp);
            return;
        }

        // Bước 3: Tạo Order + OrderDetails
        long totalPrice = calcTotal(cartItems);

        List<OrderDetail> details = new ArrayList<>();

        Order order = Order.builder()
                .user(sessionUser)
                .address(address)
                .totalPrice(totalPrice)
                .status(OrderStatus.PENDING)
                .orderDetails(details)
                .build();

        for (CartItem ci : cartItems) {
            OrderDetail d = OrderDetail.builder()
                    .order(order)
                    .product(ci.getProduct())
                    .productName(ci.getProduct().getName()) // snapshot tên SP
                    .quantity(ci.getQuantity())
                    .price(ci.getProduct().getPrice())      // snapshot giá tại thời điểm đặt
                    .build();
            details.add(d);
        }

        // Bước 4: Lưu đơn hàng (trừ stock + xóa cart trong cùng transaction)
        Order saved; // khai báo biến dùng để tham chiếu đôí tượng Oder đã lưu, mục đích để thong báo
        try {
            saved = orderDAO.save(order, selectedCartItemIds);
        } catch (IllegalStateException e) {
            List<Address> addresses = addressDAO.findByUserId(sessionUser.getId());
            req.setAttribute("cartItems", cartItems);
            req.setAttribute("cartTotal", calcTotal(cartItems));
            req.setAttribute("addresses", addresses);
            req.setAttribute("selectedIds", selectedIds);
            req.setAttribute("errorMsg", e.getMessage());
            req.getRequestDispatcher("/WEB-INF/views/customer/checkout/checkout.jsp").forward(req, resp);
            return;
        }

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
        long total = 0;

        for (CartItem ci : items) {
            total += ci.getProduct().getPrice() * ci.getQuantity();
        }

        return total;
    }

    /**
     * Lọc cart items theo selectedIds; nếu không chọn gì thì trả về tất cả (fallback Mua ngay).
     */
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
     * Hàm xác định địa chỉ giao hàng: Ưu tiên chọn địa chỉ cũ, nếu không sẽ tạo địa chỉ mới.
     *
     * @param req  Đối tượng HttpServletRequest để lấy dữ liệu từ form
     * @param user Người dùng đang thực hiện đặt hàng
     * @return Đối tượng Address hoàn chỉnh hoặc null nếu thông tin không hợp lệ
     */
    private Address resolveAddress(HttpServletRequest req, User user) {

        // --- BƯỚC 1: XỬ LÝ TRƯỜNG HỢP CHỌN ĐỊA CHỈ ĐÃ CÓ ---
        String addressIdParam = req.getParameter("addressId");

        if (addressIdParam != null && !addressIdParam.isEmpty()) {
            try {
                Long id = Long.parseLong(addressIdParam);
                Optional<Address> opt = addressDAO.findById(id);

                if (opt.isPresent()) {
                    Address address = opt.get();

                    if (address.getUser().getId().equals(user.getId())) {
                        return address;
                    }
                }

            } catch (NumberFormatException ignored) {
            }
        }

        return null;
    }
}
