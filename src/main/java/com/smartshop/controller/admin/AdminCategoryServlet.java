package com.smartshop.controller.admin;

import com.smartshop.dao.CategoryDAO;
import com.smartshop.entity.Category;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/categories")
public class AdminCategoryServlet extends HttpServlet {

    private CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        
        if ("edit".equals(action)) {
            try {
                long id = Long.parseLong(req.getParameter("id"));
                Category category = categoryDAO.findById(id);
                if (category == null) {
                    resp.sendRedirect(req.getContextPath() + "/admin/categories?error=not_found");
                    return;
                }
                req.setAttribute("category", category);
                req.getRequestDispatcher("/WEB-INF/views/admin/category/edit-category.jsp").forward(req, resp);
                return;
            } catch (Exception e) {
                resp.sendRedirect(req.getContextPath() + "/admin/categories?error=server_error");
                return;
            }
        }

        List<Category> categories = categoryDAO.findAll();
        req.setAttribute("categories", categories);
        req.getRequestDispatcher("/WEB-INF/views/admin/category/category-management.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        try {
            switch (action) {
                case "add": {
                    String name = req.getParameter("name").trim();
                    String description = req.getParameter("description");
                    if (name.isEmpty()) {
                        resp.sendRedirect(req.getContextPath() + "/admin/categories?error=empty_name");
                        return;
                    }
                    Category c = new Category();
                    c.setName(name);
                    c.setDescription(description);
                    categoryDAO.save(c);
                    resp.sendRedirect(req.getContextPath() + "/admin/categories?success=add");
                    break;
                }
                case "edit": {
                    long id = Long.parseLong(req.getParameter("id"));
                    String name = req.getParameter("name").trim();
                    String description = req.getParameter("description");
                    if (name.isEmpty()) {
                        resp.sendRedirect(req.getContextPath() + "/admin/categories?error=empty_name");
                        return;
                    }
                    Category c = categoryDAO.findById(id);
                    if (c == null) {
                        resp.sendRedirect(req.getContextPath() + "/admin/categories?error=not_found");
                        return;
                    }
                    c.setName(name);
                    c.setDescription(description);
                    categoryDAO.update(c);
                    resp.sendRedirect(req.getContextPath() + "/admin/categories?success=edit");
                    break;
                }
                case "delete": {
                    long id = Long.parseLong(req.getParameter("id"));
                    if (categoryDAO.hasProducts(id)) {
                        resp.sendRedirect(req.getContextPath() + "/admin/categories?error=has_products");
                        return;
                    }
                    categoryDAO.deleteById(id);
                    resp.sendRedirect(req.getContextPath() + "/admin/categories?success=delete");
                    break;
                }
                default:
                    resp.sendRedirect(req.getContextPath() + "/admin/categories");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin/categories?error=server_error");
        }
    }
}
