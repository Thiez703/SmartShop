package com.smartshop.filter;

import com.smartshop.dao.impl.CartDAOImpl;
import com.smartshop.dao.impl.NotificationDAOImpl;
import com.smartshop.dao.interfaces.CartDAO;
import com.smartshop.dao.interfaces.NotificationDAO;
import com.smartshop.entity.User;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Set cartItemCount + unreadNotifCount trên mỗi request cho user đã đăng nhập.
 * Dùng request.setAttribute (luôn fresh) thay vì session để badge luôn đúng.
 */
@WebFilter(filterName = "BadgeFilter", urlPatterns = "/*")
public class BadgeFilter implements Filter {

    private final CartDAO         cartDAO  = new CartDAOImpl();
    private final NotificationDAO notifDAO = new NotificationDAOImpl();

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;

        // Bỏ qua static resources — không cần badge cho CSS/JS/ảnh
        String uri = req.getRequestURI();
        String ctx = req.getContextPath();
        if (uri.startsWith(ctx + "/assets/") || uri.startsWith(ctx + "/uploads/")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        if (session != null) {
            User user = (User) session.getAttribute("sessionUser");
            if (user == null) user = (User) session.getAttribute("user");
            if (user != null) {
                try {
                    int count = cartDAO.countItems(user.getId());
                    request.setAttribute("cartItemCount", count);
                } catch (Exception e) {
                    request.setAttribute("cartItemCount", 0);
                }
                try {
                    request.setAttribute("unreadNotifCount", notifDAO.countUnread(user.getId()));
                } catch (Exception e) {
                    request.setAttribute("unreadNotifCount", 0);
                }
            }
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}
