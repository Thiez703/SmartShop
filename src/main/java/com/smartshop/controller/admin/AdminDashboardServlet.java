package com.smartshop.controller.admin;

import com.smartshop.dao.impl.OrderDAOImpl;
import com.smartshop.dao.impl.ProductDAOImpl;
import com.smartshop.dao.impl.UserDAOImpl;
import com.smartshop.dao.interfaces.OrderDAO;
import com.smartshop.dao.interfaces.ProductDAO;
import com.smartshop.dao.interfaces.UserDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin")
public class AdminDashboardServlet extends HttpServlet {

    private OrderDAO   orderDAO   = new OrderDAOImpl();
    private ProductDAO productDAO = new ProductDAOImpl();
    private UserDAO    userDAO    = new UserDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        req.setAttribute("totalOrders",     orderDAO.countAll(null));
        req.setAttribute("monthlyRevenue",  orderDAO.getMonthlyRevenue());
        req.setAttribute("totalCustomers",  userDAO.countAll()); // Simplification: count all users
        req.setAttribute("totalProducts",   productDAO.countAll());
        
        req.setAttribute("latestOrders",    orderDAO.findAll(null, 1, 5));
        req.setAttribute("topProducts",     productDAO.findTopSelling(5));

        req.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(req, resp);
    }
}
