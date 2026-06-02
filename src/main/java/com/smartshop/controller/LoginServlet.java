package com.smartshop.controller;

import com.smartshop.dao.impl.CartDAOImpl;
import com.smartshop.dao.impl.UserDAOImpl;
import com.smartshop.dao.interfaces.CartDAO;
import com.smartshop.dao.interfaces.UserDAO;
import com.smartshop.entity.User;
import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Optional;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAOImpl();
    private final CartDAO cartDAO = new CartDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // Nếu đã đăng nhập rồi thì redirect về home
        if (req.getSession(false) != null && req.getSession(false).getAttribute("sessionUser") != null) {
            resp.sendRedirect(req.getContextPath() + "/home");
            return;
        }
        req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String remember = req.getParameter("remember");

        // Validate không được trống
        if (isBlank(username) || isBlank(password)) {
            req.setAttribute("errorMessage", "Vui lòng nhập tên đăng nhập và mật khẩu.");
            req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(req, resp);
            return;
        }

        // Tìm user theo username
        Optional<User> optUser = userDAO.findByUsername(username.trim());

        if (optUser.isEmpty()) {
            req.setAttribute("errorMessage", "Tên đăng nhập hoặc mật khẩu không đúng.");
            req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(req, resp);
            return;
        }

        User user = optUser.get();

        // Kiểm tra mật khẩu BCrypt
        if (!BCrypt.checkpw(password, user.getPassword())) {
            req.setAttribute("errorMessage", "Tên đăng nhập hoặc mật khẩu không đúng.");
            req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(req, resp);
            return;
        }

        // Kiểm tra tài khoản có bị khóa không
        if (!user.isActive()) {
            req.setAttribute("errorMessage", "Tài khoản của bạn đã bị khóa. Vui lòng liên hệ hỗ trợ.");
            req.getRequestDispatcher("/WEB-INF/views/auth/login.jsp").forward(req, resp);
            return;
        }

        // Tạo session
        HttpSession session = req.getSession(true);
        session.setAttribute("sessionUser", user);

        // Khởi tạo badge giỏ hàng
        try {
            session.setAttribute("cartItemCount", cartDAO.countItems(user.getId()));
        } catch (Exception ignored) {}

        // Ghi nhớ đăng nhập — kéo dài session 7 ngày
        if ("1".equals(remember)) {
            session.setMaxInactiveInterval(7 * 24 * 60 * 60);
        }

        // Redirect theo tham số "redirect" nếu có, ngược lại dùng default theo role
        String redirectParam = req.getParameter("redirect");
        if (redirectParam != null && !redirectParam.trim().isEmpty()) {
            resp.sendRedirect(redirectParam);
        } else if (user.isAdmin()) {
            resp.sendRedirect(req.getContextPath() + "/admin");
        } else {
            resp.sendRedirect(req.getContextPath() + "/home");
        }
    }

    private static boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }
}
