package com.smartshop.filter;

import com.smartshop.entity.User;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.net.URLEncoder;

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
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req   = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;

        HttpSession session  = req.getSession(false);
        User sessionUser     = (session != null) ? (User) session.getAttribute("sessionUser") : null;

        if (sessionUser == null) {
            String requestURI  = req.getRequestURI();
            String queryString = req.getQueryString();
            String originalURL = requestURI + (queryString != null ? "?" + queryString : "");

            String loginURL = req.getContextPath() + "/login?redirect="
                    + URLEncoder.encode(originalURL, "UTF-8");

            resp.sendRedirect(loginURL);
            return;
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}
