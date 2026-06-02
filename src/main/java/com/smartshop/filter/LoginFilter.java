package com.smartshop.filter;

import com.smartshop.dao.impl.NotificationDAOImpl;
import com.smartshop.dao.interfaces.NotificationDAO;
import com.smartshop.entity.User;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.net.URLEncoder;

/**
 * Filter kiểm tra đăng nhập (Sprint 2 Task 4).
 *
 * Bảo vệ: /cart/*, /orders/*, /account/*, /review/*
 * và các đường dẫn chính xác tương ứng (/cart, /orders, /profile, /checkout, /order-success).
 *
 * Chưa login → lưu URL gốc vào tham số "redirect" → chuyển về /login.
 * Đã login   → cho đi tiếp.
 *
 * KHÔNG bao phủ /login, /register, /forgot-password để tránh redirect loop.
 */

// Bước 1: Khai báo @WebFilter — Tomcat tự đăng ký, không cần khai báo trong web.xml.
// urlPatterns liệt kê tất cả route cần bảo vệ (cả dạng chính xác lẫn wildcard /*).
@WebFilter(filterName = "LoginFilter", urlPatterns = {
        "/cart", "/cart/*",
        "/orders", "/orders/*",
        "/account", "/account/*",
        "/review", "/review/*",
        "/profile",
        "/checkout",
        "/order-success",
        "/logout"
})
public class LoginFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Không cần khởi tạo tài nguyên cho filter này
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        // Bước 2: Ép kiểu về HTTP để dùng được session, redirect, v.v.
        HttpServletRequest req   = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        // Bước 3: Lấy session hiện tại (false = không tạo mới nếu chưa có)
        //         rồi đọc attribute "sessionUser" được lưu khi đăng nhập thành công.
        HttpSession session  = req.getSession(false);
        User sessionUser     = (session != null) ? (User) session.getAttribute("sessionUser") : null;

        // Bước 4: Kiểm tra đăng nhập
        if (sessionUser == null) {
            // Bước 4a: Lưu lại URL người dùng muốn vào (kể cả query string nếu có)
            //          để sau khi đăng nhập xong có thể redirect thẳng về đúng trang.
            String requestURI  = req.getRequestURI();
            String queryString = req.getQueryString();
            String originalURL = requestURI + (queryString != null ? "?" + queryString : "");

            // Bước 4b: Encode URL để truyền an toàn qua tham số "redirect"
            String loginURL = req.getContextPath() + "/login?redirect="
                    + URLEncoder.encode(originalURL, "UTF-8");

            // Bước 4c: Redirect về trang đăng nhập — dừng filter chain tại đây
            resp.sendRedirect(loginURL);
            return;
        }

        // Bước 5: Load số thông báo chưa đọc để header badge hiển thị
        try {
            NotificationDAO notifDAO = new NotificationDAOImpl();
            int unreadCount = notifDAO.countUnread(sessionUser.getId());
            req.setAttribute("unreadNotifCount", unreadCount);
        } catch (Exception ignored) { }

        // Bước 6: Đã đăng nhập → cho request đi tiếp đến Servlet/Filter tiếp theo
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // Không cần giải phóng tài nguyên
    }
}
