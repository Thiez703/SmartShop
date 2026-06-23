package com.smartshop.controller.customer;

import com.smartshop.dao.OrderDAO;
import com.smartshop.dao.ProductDAO;
import com.smartshop.dao.ReviewDAO;
import com.smartshop.entity.Order;
import com.smartshop.entity.OrderDetail;
import com.smartshop.entity.OrderStatus;
import com.smartshop.entity.User;
import com.smartshop.util.EmailUtil;
import com.smartshop.util.NotificationUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Optional;

@WebServlet("/orders/detail")
public class OrderDetailServlet extends HttpServlet {

    private final OrderDAO   orderDAO   = new OrderDAO();
    private final ProductDAO productDAO = new ProductDAO();
    private final ReviewDAO  reviewDAO  = new ReviewDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");

        // ── Validate ID ───────────────────────────────────────────────
        String idParam = req.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/orders");
            return;
        }

        long orderId;
        try {
            orderId = Long.parseLong(idParam);
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/orders");
            return;
        }

        // ── Lấy đơn hàng (xác minh thuộc về user hiện tại) ───────────
        Optional<Order> opt = orderDAO.findByIdForUser(orderId, sessionUser.getId());
        if (opt.isEmpty()) {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        Order order = opt.get();
        req.setAttribute("order", order);

        if (order.getStatus() == OrderStatus.DELIVERED) {
            req.setAttribute("reviewedProductIds", reviewDAO.findReviewedProductIds(orderId));
        }

        req.getRequestDispatcher("/WEB-INF/views/customer/order/order-detail.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");
        if (sessionUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        long orderId;
        try {
            orderId = Long.parseLong(req.getParameter("orderId"));
        } catch (Exception e) {
            resp.sendRedirect(req.getContextPath() + "/orders");
            return;
        }

        // Xác minh đơn hàng thuộc về user hiện tại
        Optional<Order> opt = orderDAO.findByIdForUser(orderId, sessionUser.getId());
        if (opt.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/orders");
            return;
        }
        Order order = opt.get();

        String action = req.getParameter("action");

        try {
            switch (action != null ? action : "") {
                case "cancel": {
                    // Chỉ cho phép hủy khi chờ xác nhận hoặc đã xác nhận
                    if (order.getStatus() != OrderStatus.PENDING
                            && order.getStatus() != OrderStatus.CONFIRMED) {
                        resp.sendRedirect(req.getContextPath()
                                + "/orders/detail?id=" + orderId + "&error=cannot_cancel");
                        return;
                    }
                    String cancelReason = req.getParameter("cancelReason");
                    if (cancelReason == null || cancelReason.trim().isEmpty()) {
                        resp.sendRedirect(req.getContextPath()
                                + "/orders/detail?id=" + orderId + "&error=reason_required");
                        return;
                    }
                    orderDAO.updateStatus(orderId, OrderStatus.CANCELLED, cancelReason.trim());
                    // Hoàn tồn kho
                    for (OrderDetail detail : order.getOrderDetails()) { // Duyệt từng mặt hàng bên trong đơn hàng
                        productDAO.restoreStock(detail.getProduct().getId(), detail.getQuantity());
                    }
                    NotificationUtil.send(sessionUser,
                            "ORDER_CANCELLED",
                            "Đơn hàng đã hủy",
                            "Đơn hàng #" + orderId + " đã bị hủy.",
                            "/orders/detail?id=" + orderId);
                    EmailUtil.sendOrderStatusChanged(
                            sessionUser.getEmail(),
                            sessionUser.getFullname(),
                            orderId,
                            "CANCELLED");
                    resp.sendRedirect(req.getContextPath()
                            + "/orders/detail?id=" + orderId + "&success=cancelled");
                    break;
                }
                case "confirm_received": {
                    // Chỉ cho phép khi shop đã xác nhận DELIVERED và chưa confirm lần nào
                    if (order.getStatus() != OrderStatus.DELIVERED) {
                        resp.sendRedirect(req.getContextPath()
                                + "/orders/detail?id=" + orderId + "&error=cannot_confirm");
                        return;
                    }
                    if (order.isCustomerConfirmed()) {
                        resp.sendRedirect(req.getContextPath()
                                + "/orders/detail?id=" + orderId);
                        return;
                    }
                    orderDAO.confirmReceived(orderId);
                    NotificationUtil.send(sessionUser,
                            "ORDER_DELIVERED",
                            "Bạn đã nhận hàng thành công",
                            "Đơn hàng #" + orderId + " đã nhận thành công. Hãy đánh giá sản phẩm nhé!",
                            "/orders/detail?id=" + orderId);
                    resp.sendRedirect(req.getContextPath()
                            + "/orders/detail?id=" + orderId + "&success=delivered");
                    break;
                }
                default:
                    resp.sendRedirect(req.getContextPath() + "/orders/detail?id=" + orderId);
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath()
                    + "/orders/detail?id=" + orderId + "&error=server_error");
        }
    }
}
