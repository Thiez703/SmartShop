package com.smartshop.controller.customer;

import com.smartshop.dao.NotificationDAO;
import com.smartshop.entity.Notification;
import com.smartshop.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/notifications")
public class NotificationServlet extends HttpServlet {

    private final NotificationDAO notifDAO = new NotificationDAO();

    // ── GET ─────────────────────────────────────────────────────────
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        User sessionUser = (session != null) ? (User) session.getAttribute("sessionUser") : null;

        // markRead via GET: đánh dấu đã đọc rồi redirect
        String markReadParam = req.getParameter("markRead");
        if (markReadParam != null) {
            try {
                long id = Long.parseLong(markReadParam);
                notifDAO.markAsRead(id); //update đọc = true
            } catch (NumberFormatException ignored) {
            }

            //lấy tham so to từ url . có dạng ?markRead=123&to=/orders/detail?id=456
            String to = req.getParameter("to");
            if (to != null && !to.trim().isEmpty()) {
                resp.sendRedirect(req.getContextPath() + to);
            } else {
                resp.sendRedirect(req.getContextPath() + "/notifications");
            }
            return;
        }


        // Không có action → forward trang thông báo đầy đủ
        if (sessionUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        //hiển thị list thông báo
        List<Notification> list = notifDAO.findByUserId(sessionUser.getId(), 50);
        req.setAttribute("notifications", list);
        req.getRequestDispatcher("/WEB-INF/views/customer/notifications/notifications.jsp").forward(req, resp);
    }

    // ── POST ────────────────────────────────────────────────────────
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        User sessionUser = (session != null) ? (User) session.getAttribute("sessionUser") : null;
        if (sessionUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");

        if ("markAll".equals(action)) {
            notifDAO.markAllAsRead(sessionUser.getId());
            resp.sendRedirect(req.getContextPath() + "/notifications");
            return;
        }

        resp.sendRedirect(req.getContextPath() + "/notifications");
    }
}
