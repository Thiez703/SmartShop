package com.smartshop.filter;

import com.smartshop.entity.User;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Filter phân quyền Admin (Sprint 2 Task 4).
 * <p>
 * Bảo vệ toàn bộ /admin và /admin/*.
 * - Chưa login                → redirect /login
 * - Đã login, không phải admin → forward 403.jsp
 * - Là admin                  → cho vào
 */

// Bước 1: Khai báo @WebFilter — áp dụng cho /admin (chính xác) và /admin/* (mọi sub-path).
//         Tomcat tự đăng ký, không cần khai báo trong web.xml.
@WebFilter(filterName = "AdminFilter", urlPatterns = {"/admin", "/admin/*"})
public class AdminFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Không cần khởi tạo tài nguyên cho filter này
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        // Bước 2: Ép kiểu về HTTP để dùng được session, redirect, forward
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        // Bước 3: Lấy session hiện tại (false = không tạo mới nếu chưa có)
        //         rồi đọc "sessionUser" được ghi vào session khi đăng nhập thành công.
        HttpSession session = req.getSession(false);
        User sessionUser = (session != null) ? (User) session.getAttribute("sessionUser") : null;

        // Bước 4 — Case 1: Chưa đăng nhập
        //          Redirect về /login (không truyền ?redirect vì admin không quay lại /admin/*
        //          sau khi login bằng tài khoản thường).
        if (sessionUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Bước 5 — Case 2: Đã đăng nhập nhưng KHÔNG phải admin
        //          Dùng forward (không redirect) để URL trên trình duyệt không thay đổi
        //          và trả về trang 403 với đầy đủ header/footer.
        if (!sessionUser.isAdmin()) {
            req.getRequestDispatcher("/WEB-INF/views/common/403.jsp")
                    .forward(req, resp);
            return;
        }

        // Bước 6 — Case 3: Là admin → cho request đi tiếp đến Servlet admin
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // Không cần giải phóng tài nguyên
    }
}
