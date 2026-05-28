package com.smartshop.controller.customer;

import com.smartshop.dao.impl.OrderDAOImpl;
import com.smartshop.dao.interfaces.OrderDAO;
import com.smartshop.entity.Order;
import com.smartshop.entity.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Optional;

@WebServlet("/order-success")
public class OrderSuccessServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        User sessionUser = (User) req.getSession(false).getAttribute("sessionUser");

        String idParam = req.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/orders");
            return;
        }

        long orderId;
        try {
            orderId = Long.parseLong(idParam);
        } catch (NumberFormatException e) {
            resp.sendRedirect(req.getContextPath() + "/orders");
            return;
        }

        Optional<Order> opt = orderDAO.findByIdForUser(orderId, sessionUser.getId());
        if (opt.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/orders");
            return;
        }

        req.setAttribute("order", opt.get());
        req.getRequestDispatcher("/WEB-INF/views/customer/order-success.jsp").forward(req, resp);
    }
}
