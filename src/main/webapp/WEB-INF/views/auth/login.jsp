<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Đăng nhập — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/auth/login.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="auth-page">
    <div class="auth-card">
        <!-- Logo -->
        <div class="auth-logo">
            <i class="bi bi-bag-heart-fill"></i>
            <div class="auth-logo-text">Smart<span>Shop</span></div>
        </div>
        <div class="auth-title">Đăng nhập</div>

        <!-- Alert đăng ký thành công -->
        <c:if test="${param.registered == 'true'}">
        <div class="alert alert-success d-flex align-items-center gap-2 mb-3" style="border-radius:10px;font-size:13px;">
            <i class="bi bi-check-circle-fill"></i> Đăng ký thành công! Hãy đăng nhập để tiếp tục.
        </div>
        </c:if>

        <!-- Alert lỗi -->
        <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger d-flex align-items-center gap-2 mb-3" style="border-radius:10px;font-size:13px;">
            <i class="bi bi-exclamation-circle-fill"></i> ${errorMessage}
        </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post" id="loginForm" novalidate>

            <!-- Username -->
            <label class="auth-label" for="username">Tên đăng nhập</label>
            <div class="auth-input-wrap">
                <i class="bi bi-person input-icon"></i>
                <input type="text" id="username" name="username" class="auth-input ${not empty fieldErrors.username ? 'is-invalid' : ''}"
                       placeholder="Nhập tên đăng nhập" value="${param.username}" autocomplete="username" required>
                <c:if test="${not empty fieldErrors.username}">
                    <div class="invalid-feedback">${fieldErrors.username}</div>
                </c:if>
            </div>

            <!-- Password -->
            <label class="auth-label" for="password">Mật khẩu</label>
            <div class="auth-input-wrap">
                <i class="bi bi-lock input-icon"></i>
                <input type="password" id="password" name="password" class="auth-input ${not empty fieldErrors.password ? 'is-invalid' : ''}"
                       placeholder="Nhập mật khẩu" autocomplete="current-password" required>
                <button type="button" class="toggle-password" onclick="togglePwd('password', this)" aria-label="Hiện/ẩn mật khẩu">
                    <i class="bi bi-eye"></i>
                </button>
                <c:if test="${not empty fieldErrors.password}">
                    <div class="invalid-feedback">${fieldErrors.password}</div>
                </c:if>
            </div>

            <!-- Options -->
            <div class="auth-options">
                <label class="remember-check">
                    <input type="checkbox" name="remember" value="1"> Ghi nhớ đăng nhập
                </label>
                <a href="${pageContext.request.contextPath}/forgot-password">Quên mật khẩu?</a>
            </div>

            <!-- Submit -->
            <button type="submit" class="btn-auth">
                <i class="bi bi-box-arrow-in-right me-2"></i>Đăng nhập
            </button>
        </form>

        <div class="auth-divider">hoặc</div>

        <div class="auth-footer">
            Chưa có tài khoản? <a href="${pageContext.request.contextPath}/register">Đăng ký ngay</a>
        </div>
    </div>
</div>

<c:set var="extraJs" value="/assets/js/auth/login.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
