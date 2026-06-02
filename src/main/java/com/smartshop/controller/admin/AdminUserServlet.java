package com.smartshop.controller.admin;

import com.smartshop.dao.impl.UserDAOImpl;
import com.smartshop.dao.interfaces.UserDAO;
import com.smartshop.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/users")
public class AdminUserServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        int page = 1;
        try {
            page = Integer.parseInt(req.getParameter("page"));
        } catch (Exception ignored) {}
        
        int pageSize = 10;
        List<User> users = userDAO.findAll(page, pageSize);
        long totalUsers = userDAO.countAll();
        int totalPages = (int) Math.ceil((double) totalUsers / pageSize);

        req.setAttribute("users", users);
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages", totalPages);
        
        req.getRequestDispatcher("/WEB-INF/views/admin/user-management.jsp").forward(req, resp);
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
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin/users");
        }
    }
}
