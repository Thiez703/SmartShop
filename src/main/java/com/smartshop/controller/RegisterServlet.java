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

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 1. Lấy data từ form
        String username = req.getParameter("username");
        String email    = req.getParameter("email");
        String password = req.getParameter("password");
        String fullname = req.getParameter("fullname");

        // 2. Validate — không được trống
        if (isBlank(username) || isBlank(email) || isBlank(password) || isBlank(fullname)) {
            forwardWithError(req, resp, "Vui lòng điền đầy đủ thông tin.");
            return;
        }

        // Validate — username chưa tồn tại
        if (userDAO.findByUsername(username.trim()).isPresent()) {
            forwardWithError(req, resp, "Tên đăng nhập đã tồn tại, vui lòng chọn tên khác.");
            return;
        }

        // Validate — email chưa tồn tại
        if (userDAO.findByEmail(email.trim()).isPresent()) {
            forwardWithError(req, resp, "Email này đã được sử dụng, vui lòng dùng email khác.");
            return;
        }

        // 3. Hash password bằng BCrypt
        String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());

        // 4. Tạo User object và lưu DB
        User user = User.builder()
                .username(username.trim())
                .email(email.trim())
                .password(hashedPassword)
                .fullname(fullname.trim())
                .isAdmin(false)
                .active(true)
                .build();

        userDAO.save(user);

        // 5. Gửi email chào mừng (không block flow nếu lỗi gửi mail)
        try {
            String subject = "Chào mừng bạn đến với SmartShop!";
            String body = "<p>Xin chào <b>" + fullname.trim() + "</b>,</p>"
                    + "<p>Tài khoản <b>" + username.trim() + "</b> của bạn đã được tạo thành công.</p>"
                    + "<p>Hãy đăng nhập và khám phá hàng nghìn sản phẩm tại SmartShop!</p>"
                    + "<br><p>Trân trọng,<br>Đội ngũ SmartShop</p>";
            EmailUtil.sendEmail(email.trim(), subject, body);
        } catch (Exception e) {
            getServletContext().log("Không thể gửi email chào mừng tới: " + email, e);
        }

        // 6. Redirect về trang login, kèm flag thông báo đăng ký thành công
        resp.sendRedirect(req.getContextPath() + "/login?registered=true");
    }

    // ==================== Helper methods ====================

    private static boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }

    private void forwardWithError(HttpServletRequest req, HttpServletResponse resp, String msg)
            throws ServletException, IOException {
        req.setAttribute("error", msg);
        req.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(req, resp);
    }
}
