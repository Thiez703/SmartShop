package com.smartshop.controller;

import com.smartshop.DbTestBase;
import com.smartshop.entity.User;
import org.junit.Test;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.times;
import static org.mockito.Mockito.verify;

/** Test LoginServlet.doPost với UserDAO + MySQL thật (smartshop_test). */
public class LoginServletTest extends DbTestBase {

    private static final String MSG_EMPTY = "Vui lòng nhập email và mật khẩu.";
    private static final String MSG_WRONG = "Email hoặc mật khẩu không đúng.";
    private static final String MSG_LOCKED = "Tài khoản của bạn đã bị khóa. Vui lòng liên hệ hỗ trợ.";

    private void login(String email, String password) throws Exception {
        params.put("email", email);
        params.put("password", password);
        new LoginServlet().doPost(req, resp);
    }

    /** Phân vùng tương đương: email trống / mật khẩu trống / chỉ có khoảng trắng. */
    @Test
    public void tc01_emptyCredentials_showRequiredError() throws Exception {
        login("", PASSWORD);
        login("an@smartshop.com", "");
        login("   ", "   ");

        verify(req, times(3)).setAttribute("errorMessage", MSG_EMPTY);
        verify(dispatcher, times(3)).forward(req, resp);
        verify(req, never()).getSession(true);
    }

    /** Đoán lỗi (bảo mật). BUG: LoginServlet.java:84 sendRedirect thẳng tham số redirect, không kiểm tra (open redirect). */
    @Test
    public void tc02_redirectToExternalSite_isNotFollowed() throws Exception {
        newUser("an@smartshop.com", true);
        params.put("redirect", "https://evil.example.com");
        login("an@smartshop.com", PASSWORD);

        verify(resp, never()).sendRedirect("https://evil.example.com");
    }

    /** Phân vùng tương đương: email không tồn tại và mật khẩu sai phải cùng một thông báo (không lộ email nào đã đăng ký). */
    @Test
    public void tc03_wrongCredentials_sameGenericError() throws Exception {
        newUser("an@smartshop.com", true);
        login("khongtontai@smartshop.com", PASSWORD);
        login("an@smartshop.com", "Sai@0000");

        verify(req, times(2)).setAttribute("errorMessage", MSG_WRONG);
        verify(dispatcher, times(2)).forward(req, resp);
        verify(session, never()).setAttribute(eq("sessionUser"), any());
    }

    /** Chuyển trạng thái: tài khoản active = 0 không đăng nhập được dù mật khẩu đúng. */
    @Test
    public void tc04_lockedAccountWithCorrectPassword_isRejected() throws Exception {
        newUser("an@smartshop.com", false);
        login("an@smartshop.com", PASSWORD);

        verify(req).setAttribute("errorMessage", MSG_LOCKED);
        verify(dispatcher).forward(req, resp);
        verify(session, never()).setAttribute(eq("sessionUser"), any());
        verify(resp, never()).sendRedirect(anyString());
    }

    /** Bảng quyết định: vai trò (khách / admin) x tham số redirect nội bộ -> trang đích. */
    @Test
    public void tc05_successfulLogin_routesByRoleAndInternalRedirect() throws Exception {
        newUser("an@smartshop.com", true, false);
        newUser("admin@smartshop.com", true, true);

        login("an@smartshop.com", PASSWORD);
        verify(resp).sendRedirect("/SmartShop/home");

        login("admin@smartshop.com", PASSWORD);
        verify(resp).sendRedirect("/SmartShop/admin");

        params.put("redirect", "/SmartShop/orders");
        login("an@smartshop.com", PASSWORD);
        verify(resp).sendRedirect("/SmartShop/orders");

        verify(session, times(3)).setAttribute(eq("sessionUser"), any(User.class));
        verify(req, never()).setAttribute(eq("errorMessage"), any());
    }
}
