package com.smartshop.filter;

import com.smartshop.dao.NotificationDAO;
import com.smartshop.entity.Notification;
import com.smartshop.entity.User;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebFilter("/*")
public class GlobalNotificationFilter implements Filter {

    private NotificationDAO notifDAO;

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        notifDAO = new NotificationDAO();
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
            
        HttpServletRequest req = (HttpServletRequest) request;
        
        // Bỏ qua các file tĩnh (css, js, images) để tối ưu hiệu năng
        String path = req.getRequestURI();
        if (path.contains("/assets/") || path.contains("/uploads/")) {
            chain.doFilter(request, response);
            return;
        }

        HttpSession session = req.getSession(false);
        
        if (session != null && session.getAttribute("sessionUser") != null) {
            User user = (User) session.getAttribute("sessionUser");
            
            try {
                int unreadCount = notifDAO.countUnread(user.getId());
                // Lấy 5 thông báo mới nhất
                List<Notification> topNotifs = notifDAO.findByUserId(user.getId(), 5);
                
                // Đẩy vào request để JSP sử dụng
                req.setAttribute("unreadNotifCount", unreadCount);
                req.setAttribute("topNotifications", topNotifs);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
    }
}
