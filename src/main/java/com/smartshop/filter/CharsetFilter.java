package com.smartshop.filter;

import javax.servlet.*;
import java.io.IOException;

/**
 * Filter đảm bảo toàn bộ request và response đều dùng encoding UTF-8.
 * Khai báo trong web.xml, áp dụng cho tất cả URL (/*).
 */
public class CharsetFilter implements Filter {

    private String encoding;

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Lấy encoding từ init-param trong web.xml (mặc định UTF-8)
        encoding = filterConfig.getInitParameter("encoding");
        if (encoding == null) {
            encoding = "UTF-8";
        }
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        // Thiết lập encoding cho request và response
        request.setCharacterEncoding(encoding);
        response.setCharacterEncoding(encoding);
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // Không cần giải phóng tài nguyên
    }
}
