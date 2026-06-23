package com.smartshop.controller;
// ĐÃ ĐỌC
import com.smartshop.dao.UserDAO;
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

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 1. Lấy data từ form
        String email           = req.getParameter("email");
        String password        = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");
        String fullname        = req.getParameter("fullname");

        // 2. Validate — không được trống
        if ((email == null || email.trim().isEmpty()) || (password == null || password.trim().isEmpty()) || (fullname == null || fullname.trim().isEmpty())) {
            req.setAttribute("error", "Vui lòng điền đầy đủ thông tin.");
            req.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(req, resp);
            return;
        }

        if (password.length() < 6) {
            req.setAttribute("error", "Mật khẩu phải có ít nhất 6 ký tự.");
            req.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(req, resp);
            return;
        }

        if (!password.equals(confirmPassword)) {
            req.setAttribute("error", "Mật khẩu xác nhận không khớp.");
            req.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(req, resp);
            return;
        }

        // Validate — email chưa tồn tại
        if (userDAO.findByEmail(email.trim()).isPresent()) {
            req.setAttribute("error", "Email này đã được sử dụng, vui lòng dùng email khác.");
            req.getRequestDispatcher("/WEB-INF/views/auth/register.jsp").forward(req, resp);
            return;
        }

        // 3. Hash password bằng BCrypt
        String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());

        // 4. Tạo User object và lưu DB
        User user = User.builder()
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
                    + "<p>Tài khoản của bạn đã được tạo thành công với email <b>" + email.trim() + "</b>.</p>"
                    + "<p>Hãy đăng nhập và khám phá hàng nghìn sản phẩm tại SmartShop!</p>"
                    + "<br><p>Trân trọng,<br>Đội ngũ SmartShop</p>";
            EmailUtil.sendEmail(email.trim(), subject, body);
        } catch (Exception e) {
            getServletContext().log("Không thể gửi email chào mừng tới: " + email, e);
        }

        // 6. Redirect về trang login, kèm flag thông báo đăng ký thành công
        resp.sendRedirect(req.getContextPath() + "/login?registered=true");
    }

}
