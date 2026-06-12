package com.smartshop.controller.customer;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/category")
public class CategoryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String id = req.getParameter("id");
        String base = req.getContextPath() + "/products";
        if (id != null && !id.isEmpty()) {
            resp.sendRedirect(base + "?categoryId=" + id);
        } else {
            resp.sendRedirect(base);
        }
    }
}
