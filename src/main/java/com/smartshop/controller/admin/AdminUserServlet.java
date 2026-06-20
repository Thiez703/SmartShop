package com.smartshop.controller.admin;

import com.smartshop.dao.UserDAO;
import com.smartshop.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.Optional;

@WebServlet("/admin/users")
public class AdminUserServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("edit".equals(action)) {
            try {
                long id = Long.parseLong(req.getParameter("id"));
                Optional<User> optUser = userDAO.findById(id);
                if (!optUser.isPresent()) {
                    resp.sendRedirect(req.getContextPath() + "/admin/users?error=not_found");
                    return;
                }
                User user = optUser.get();
                req.setAttribute("userEdit", user);
                req.getRequestDispatcher("/WEB-INF/views/admin/user/edit-user.jsp").forward(req, resp);
                return;
            } catch (Exception e) {
                resp.sendRedirect(req.getContextPath() + "/admin/users?error=server_error");
                return;
            }
        }


        int page = 1;
        try {
            page = Integer.parseInt(req.getParameter("page"));
        } catch (Exception ignored) {
        }

        String keyword = req.getParameter("keyword");
        String roleParam = req.getParameter("role");   // "admin" | "customer" | null
        String statusParam = req.getParameter("status"); // "active" | "locked" | null

        Boolean isAdmin = null;
        if ("admin".equals(roleParam)) isAdmin = true;
        else if ("customer".equals(roleParam)) isAdmin = false;

        Boolean isActive = null;
        if ("active".equals(statusParam)) isActive = true;
        else if ("locked".equals(statusParam)) isActive = false;

        int pageSize = 10;
        List<User> users = userDAO.findAll(keyword, isAdmin, isActive, page, pageSize);
        long totalUsers = userDAO.countAll(keyword, isAdmin, isActive);
        int totalPages = (int) Math.ceil((double) totalUsers / pageSize);

        req.setAttribute("users", users);
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("keyword", keyword != null ? keyword : "");
        req.setAttribute("roleFilter", roleParam != null ? roleParam : "");
        req.setAttribute("statusFilter", statusParam != null ? statusParam : "");

        req.getRequestDispatcher("/WEB-INF/views/admin/user/user-management.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if ("toggleStatus".equals(action)) {
            try {
                Long id = Long.parseLong(req.getParameter("id"));
                boolean active = Boolean.parseBoolean(req.getParameter("active"));
                userDAO.updateStatus(id, active);
                resp.sendRedirect(req.getContextPath() + "/admin/users?success=status_updated");
            } catch (Exception e) {
                resp.sendRedirect(req.getContextPath() + "/admin/users?error=invalid_id");
            }
        } else if ("edit".equals(action)) {
            req.setCharacterEncoding("UTF-8");
            try {
                Long id = Long.parseLong(req.getParameter("id"));
                String fullname = req.getParameter("fullname");
                String email = req.getParameter("email");
                boolean isAdmin = "true".equals(req.getParameter("isAdmin"));

                if (fullname == null || fullname.trim().isEmpty()) {
                    req.getSession().setAttribute("userEditError", "Họ tên không được để trống.");
                    resp.sendRedirect(req.getContextPath() + "/admin/users");
                    return;
                }
                if (email == null || email.trim().isEmpty()) {
                    req.getSession().setAttribute("userEditError", "Email không được để trống.");
                    resp.sendRedirect(req.getContextPath() + "/admin/users");
                    return;
                }

                userDAO.updateInfo(id, fullname.trim(), email.trim(), isAdmin);
                resp.sendRedirect(req.getContextPath() + "/admin/users?success=user_updated");
            } catch (Exception e) {
                resp.sendRedirect(req.getContextPath() + "/admin/users?error=edit_failed");
            }
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/users");
        }
    }
}
