package com.smartshop.controller.admin;

import com.smartshop.dao.impl.OrderDAOImpl;
import com.smartshop.dao.impl.ProductDAOImpl;
import com.smartshop.dao.interfaces.OrderDAO;
import com.smartshop.dao.interfaces.ProductDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/reports")
public class AdminReportServlet extends HttpServlet {

    private OrderDAO   orderDAO   = new OrderDAOImpl();
    private ProductDAO productDAO = new ProductDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        req.setAttribute("totalRevenue",   orderDAO.getTotalRevenue());
        req.setAttribute("monthlyRevenue", orderDAO.getMonthlyRevenue());
        req.setAttribute("topProducts",    productDAO.findTopSelling(10));
        
        req.getRequestDispatcher("/WEB-INF/views/admin/report.jsp").forward(req, resp);
    }
}
