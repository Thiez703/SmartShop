package com.smartshop.controller.admin;

import com.smartshop.dao.OrderDAO;
import com.smartshop.dao.ProductDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/reports")
public class AdminReportServlet extends HttpServlet {

    private OrderDAO   orderDAO   = new OrderDAO();
    private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String tab = req.getParameter("tab");
        if (tab == null || tab.isEmpty()) tab = "revenue";
        req.setAttribute("tab", tab);

        req.setAttribute("totalRevenue",   orderDAO.getTotalRevenue());
        req.setAttribute("monthlyRevenue", orderDAO.getMonthlyRevenue());
        req.setAttribute("topProducts",    productDAO.findTopSelling(10));

        req.getRequestDispatcher("/WEB-INF/views/admin/report.jsp").forward(req, resp);
    }
}
