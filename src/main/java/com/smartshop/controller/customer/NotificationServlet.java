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
        req.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession(false);
        User sessionUser = (session != null) ? (User) session.getAttribute("sessionUser") : null;

        // markRead via GET: đánh dấu đã đọc rồi redirect
        String markReadParam = req.getParameter("markRead");
        if (markReadParam != null) {
            try {
                long id = Long.parseLong(markReadParam);
                notifDAO.markAsRead(id);
            } catch (NumberFormatException ignored) {
            }
            String to = req.getParameter("to");
            if (to != null && !to.isBlank()) {
                resp.sendRedirect(req.getContextPath() + to);
            } else {
                resp.sendRedirect(req.getContextPath() + "/notifications");
            }
            return;
        }

        // action=list → JSON (dropdown)
        if ("list".equals(req.getParameter("action"))) {
            resp.setContentType("application/json;charset=UTF-8");

            if (sessionUser == null) {
                resp.getWriter().write("{\"unread\":0,\"notifications\":[]}");
                return;
            }

            List<Notification> list = notifDAO.findByUserId(sessionUser.getId(), 20);
            int unread = notifDAO.countUnread(sessionUser.getId());

            StringBuilder json = new StringBuilder();
            json.append("{\"unread\":").append(unread).append(",\"notifications\":[");
            for (int i = 0; i < list.size(); i++) {
                Notification n = list.get(i);
                if (i > 0) json.append(",");
                json.append("{")
                        .append("\"id\":").append(n.getId()).append(",")
                        .append("\"title\":\"").append(escapeJson(n.getTitle())).append("\",")
                        .append("\"message\":\"").append(escapeJson(n.getMessage())).append("\",")
                        .append("\"link\":\"").append(escapeJson(n.getLink())).append("\",")
                        .append("\"type\":\"").append(escapeJson(n.getType())).append("\",")
                        .append("\"isRead\":").append(n.isRead()).append(",")
                        .append("\"createdAt\":\"").append(n.getCreatedAt().toString()).append("\"")
                        .append("}");
            }
            json.append("]}");
            resp.getWriter().write(json.toString());
            return;
        }

        // Không có action → forward trang thông báo đầy đủ
        if (sessionUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        List<Notification> list = notifDAO.findByUserId(sessionUser.getId(), 50);
        req.setAttribute("notifications", list);
        req.getRequestDispatcher("/WEB-INF/views/customer/notifications/notifications.jsp").forward(req, resp);
    }

    // ── POST ────────────────────────────────────────────────────────
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession(false);
        User sessionUser = (session != null) ? (User) session.getAttribute("sessionUser") : null;
        if (sessionUser == null) {
            resp.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }

        String action = req.getParameter("action");

        if ("markRead".equals(action)) {
            resp.setContentType("application/json;charset=UTF-8");
            try {
                long id = Long.parseLong(req.getParameter("id"));
                notifDAO.markAsRead(id);
                resp.getWriter().write("{\"ok\":true}");
            } catch (NumberFormatException e) {
                resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            }
            return;
        }

        if ("markAll".equals(action)) {
            notifDAO.markAllAsRead(sessionUser.getId());
            resp.sendRedirect(req.getContextPath() + "/notifications");
            return;
        }

        resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
    }

    private String escapeJson(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\")
                .replace("\"", "\\\"")
                .replace("\n", "\\n")
                .replace("\r", "\\r")
                .replace("\t", "\\t");
    }
}
