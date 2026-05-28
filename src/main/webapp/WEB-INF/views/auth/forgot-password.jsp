<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Quên mật khẩu — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/auth/forgot-password.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="auth-page">
    <div class="auth-card">
        <!-- Form state -->
        <div class="form-state" id="formState">
            <div class="auth-key-icon">
                <i class="bi bi-key-fill" style="font-size:48px;"></i>
            </div>
            <div class="auth-title">Quên mật khẩu</div>
            <p class="auth-desc">Nhập tên đăng nhập và email đã đăng ký. Chúng tôi sẽ gửi mật khẩu mới về email của bạn.</p>

            <form id="forgotForm" onsubmit="handleForgot(event)"
                  data-url="${pageContext.request.contextPath}/forgot-password">
                <label class="auth-label" for="username">Tên đăng nhập</label>
                <div class="auth-input-wrap">
                    <i class="bi bi-person input-icon"></i>
                    <input type="text" id="username" class="auth-input" placeholder="Nhập tên đăng nhập" required>
                </div>

                <label class="auth-label" for="email">Email đăng ký</label>
                <div class="auth-input-wrap">
                    <i class="bi bi-envelope input-icon"></i>
                    <input type="email" id="email" class="auth-input" placeholder="Nhập email của bạn" required>
                </div>

                <p id="formError" style="color:#c62828;font-size:14px;min-height:20px;margin-bottom:8px;"></p>

                <button type="submit" class="btn-auth">
                    <i class="bi bi-send me-1"></i>Lấy lại mật khẩu
                </button>
            </form>

            <div class="back-link">
                <a href="${pageContext.request.contextPath}/login"><i class="bi bi-arrow-left me-1"></i>Quay về đăng nhập</a>
            </div>
        </div>

        <!-- Success state -->
        <div class="success-state" id="successState">
            <div class="success-icon-wrap">
                <i class="bi bi-envelope-check-fill" style="font-size:36px;color:#2E7D32;"></i>
            </div>
            <div class="success-title">Email đã được gửi!</div>
            <p class="success-desc">
                Chúng tôi đã gửi mật khẩu mới vào địa chỉ email của bạn. Vui lòng kiểm tra hộp thư và đăng nhập với mật khẩu mới.
            </p>
            <a href="${pageContext.request.contextPath}/login" class="btn-auth" style="display:inline-flex;align-items:center;justify-content:center;gap:8px;text-decoration:none;">
                <i class="bi bi-box-arrow-in-right me-1"></i>Đăng nhập ngay
            </a>
        </div>
    </div>
</div>

<c:set var="extraJs" value="/assets/js/auth/forgot-password.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
