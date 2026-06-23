package com.smartshop.controller.customer;

import com.smartshop.dao.OrderDAO;
import com.smartshop.entity.Order;
import com.smartshop.entity.OrderStatus;
import com.smartshop.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/orders")
public class OrderListServlet extends HttpServlet {

    private static final int PAGE_SIZE = 5;

    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");

        // ── Đọc tham số ──────────────────────────────────────────────
        OrderStatus status = parseStatus(req.getParameter("status"));
        int page = parsePageNumber(req.getParameter("page"));

        // ── Truy vấn qua DAO ─────────────────────────────────────────
        List<Order> orders = orderDAO.findByUserId(sessionUser.getId(), status, page, PAGE_SIZE); // Laays danh sách orders
        long totalElements = orderDAO.countByUserId(sessionUser.getId(), status); // Tổng có bao nhiêu đơn hàng
        int totalPages = (int) Math.ceil((double) totalElements / PAGE_SIZE); //tổng số trang

        // ── Truyền vào request ───────────────────────────────────────
        req.setAttribute("orders", orders);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("currentPage", page);
        req.setAttribute("statusFilter", req.getParameter("status")); // chuỗi gốc để tab active

        req.getRequestDispatcher("/WEB-INF/views/customer/order/order-list.jsp").forward(req, resp);
    }

    private OrderStatus parseStatus(String s) {
        if (s == null || s.isEmpty()) return null;
        try {
            return OrderStatus.valueOf(s);
        } catch (IllegalArgumentException e) {
            return null;
        }
    }

    private int parsePageNumber(String s) {
        try {
            int p = (s != null && !s.isEmpty()) ? Integer.parseInt(s) : 1;
            return p < 1 ? 1 : p;
        } catch (NumberFormatException e) {
            return 1;
        }
    }
}
