package com.smartshop.controller;

import com.smartshop.dao.impl.UserDAOImpl;
import com.smartshop.dao.interfaces.UserDAO;
import com.smartshop.entity.User;
import com.smartshop.util.EmailUtil;
import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.security.SecureRandom;
import java.util.Optional;

@WebServlet("/forgot-password")
public class ForgotPasswordServlet extends HttpServlet {

    private static final String CHARS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
    private static final int PASSWORD_LENGTH = 10;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/auth/forgot-password.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        resp.setContentType("application/json;charset=UTF-8");

        String username = req.getParameter("username");
        String email    = req.getParameter("email");

        if (username == null || username.isBlank() || email == null || email.isBlank()) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            resp.getWriter().write("{\"success\":false,\"message\":\"Vui lòng nhập đầy đủ thông tin.\"}");
            return;
        }

        UserDAO userDAO = new UserDAOImpl();
        Optional<User> optUser = userDAO.findByUsername(username.trim());

        if (optUser.isEmpty() || !optUser.get().getEmail().equalsIgnoreCase(email.trim())) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            resp.getWriter().write("{\"success\":false,\"message\":\"Tên đăng nhập hoặc email không đúng.\"}");
            return;
        }

        User user = optUser.get();
        String newPassword = generatePassword();
        String hashedPassword = BCrypt.hashpw(newPassword, BCrypt.gensalt());

        // Gửi email TRƯỚC, chỉ lưu DB khi gửi thành công
        try {
            String subject = "SmartShop — Mật khẩu mới của bạn";
            String body    = buildEmailBody(
                    user.getFullname() != null ? user.getFullname() : user.getUsername(),
                    newPassword);
            EmailUtil.sendEmail(user.getEmail(), subject, body);
        } catch (Exception e) {
            resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            resp.getWriter().write("{\"success\":false,\"message\":\"Gửi email thất bại, vui lòng thử lại.\"}");
            return;
        }

        user.setPassword(hashedPassword);
        userDAO.update(user);

        resp.getWriter().write("{\"success\":true}");
    }

    private String generatePassword() {
        SecureRandom random = new SecureRandom();
        StringBuilder sb = new StringBuilder(PASSWORD_LENGTH);
        for (int i = 0; i < PASSWORD_LENGTH; i++) {
            sb.append(CHARS.charAt(random.nextInt(CHARS.length())));
        }
        return sb.toString();
    }

    private String buildEmailBody(String name, String newPassword) {
        return "<div style='font-family:Arial,sans-serif;max-width:500px;margin:auto;padding:24px;"
                + "border:1px solid #eee;border-radius:8px;'>"
                + "<h2 style='color:#E53935;'>SmartShop</h2>"
                + "<p>Xin chào <strong>" + name + "</strong>,</p>"
                + "<p>Mật khẩu mới của bạn là:</p>"
                + "<div style='font-size:22px;font-weight:bold;letter-spacing:4px;padding:12px 20px;"
                + "background:#f5f5f5;border-radius:6px;display:inline-block;'>"
                + newPassword
                + "</div>"
                + "<p style='margin-top:16px;color:#555;'>Vui lòng đăng nhập và <strong>đổi mật khẩu</strong>"
                + " ngay sau khi nhận được email này.</p>"
                + "<p style='color:#aaa;font-size:12px;'>Nếu bạn không yêu cầu đặt lại mật khẩu,"
                + " hãy bỏ qua email này.</p>"
                + "</div>";
    }
}
