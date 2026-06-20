package com.smartshop.controller.admin;

import com.smartshop.dao.OrderDAO;
import com.smartshop.entity.Order;
import com.smartshop.entity.OrderStatus;
import com.smartshop.util.EmailUtil;
import com.smartshop.util.NotificationUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/orders", "/admin/orders/detail"})
public class AdminOrderServlet extends HttpServlet {

    private OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // ── Chi tiết 1 đơn hàng ──────────────────────────────────────
        String idParam = req.getParameter("id");
        if (idParam != null && !idParam.isEmpty()) {
            try {
                long orderId = Long.parseLong(idParam);
                orderDAO.findById(orderId).ifPresentOrElse(order -> {
                    try {
                        req.setAttribute("order", order);
                        req.getRequestDispatcher("/WEB-INF/views/admin/order/order-detail.jsp")
                                .forward(req, resp);
                    } catch (Exception e) {
                        throw new RuntimeException(e);
                    }
                }, () -> {
                    try {
                        resp.sendError(HttpServletResponse.SC_NOT_FOUND);
                    } catch (Exception e) {
                        throw new RuntimeException(e);
                    }
                });
            } catch (NumberFormatException e) {
                resp.sendRedirect(req.getContextPath() + "/admin/orders");
            }
            return;
        }

        // ── Danh sách đơn hàng ───────────────────────────────────────
        int page = 1;
        try {
            page = Integer.parseInt(req.getParameter("page"));
        } catch (Exception ignored) {
        }

        String statusParam = req.getParameter("status");
        OrderStatus status = null;
        if (statusParam != null && !statusParam.isEmpty()) {
            try {
                status = OrderStatus.valueOf(statusParam);
            } catch (Exception ignored) {
            }
        }

        String keyword = req.getParameter("keyword");
        if (keyword != null) keyword = keyword.trim();
        if (keyword != null && keyword.isEmpty()) keyword = null;

        int pageSize = 10;
        List<Order> orders = orderDAO.findAll(status, keyword, page, pageSize);
        long totalOrders = orderDAO.countAll(status, keyword);
        int totalPages = (int) Math.ceil((double) totalOrders / pageSize);

        req.setAttribute("orders", orders);
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("status", statusParam);
        req.setAttribute("keyword", keyword);

        req.getRequestDispatcher("/WEB-INF/views/admin/order/order-management.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if ("updateStatus".equals(action)) {
            try {
                Long id = Long.parseLong(req.getParameter("id"));
                OrderStatus newStatus = OrderStatus.valueOf(req.getParameter("status"));

                Order existing = orderDAO.findById(id).orElse(null);
                if (existing == null) {
                    resp.sendRedirect(req.getContextPath() + "/admin/orders?error=invalid_data");
                    return;
                }

                boolean valid = switch (existing.getStatus()) {
                    case PENDING -> newStatus == OrderStatus.CONFIRMED || newStatus == OrderStatus.CANCELLED;
                    case CONFIRMED -> newStatus == OrderStatus.SHIPPING || newStatus == OrderStatus.CANCELLED;
                    case SHIPPING -> newStatus == OrderStatus.DELIVERED;
                    default -> false;
                };
                if (!valid) {
                    resp.sendRedirect(req.getContextPath() + "/admin/orders?error=invalid_transition");
                    return;
                }

                orderDAO.updateStatus(id, newStatus);
                OrderStatus status = newStatus;
                // Gửi thông báo cho chủ đơn hàng
                orderDAO.findById(id).ifPresent(updatedOrder -> {
                    String title, message;
                    if (status == OrderStatus.CONFIRMED) {
                        title = "Đơn hàng đã xác nhận";
                        message = "Đơn hàng #" + id + " đã được xác nhận và đang chuẩn bị hàng.";
                    } else if (status == OrderStatus.SHIPPING) {
                        title = "Đơn hàng đang giao";
                        message = "Đơn hàng #" + id + " đang trên đường giao đến bạn.";
                    } else {
                        title = "Cập nhật đơn hàng";
                        message = "Đơn hàng #" + id + " đã được cập nhật trạng thái.";
                    }
                    NotificationUtil.send(updatedOrder.getUser(), status.name(),
                            title, message, "/orders/detail?id=" + id);
                    // Gửi email thông báo thay đổi trạng thái (async)
                    if (updatedOrder.getUser() != null
                            && updatedOrder.getUser().getEmail() != null) {
                        EmailUtil.sendOrderStatusChanged(
                                updatedOrder.getUser().getEmail(),
                                updatedOrder.getUser().getFullname(),
                                id,
                                status.name());
                    }
                });
                resp.sendRedirect(req.getContextPath() + "/admin/orders?success=status_updated");
            } catch (Exception e) {
                resp.sendRedirect(req.getContextPath() + "/admin/orders?error=invalid_data");
            }
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/orders");
        }
    }
}
