<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Đăng ký — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/auth/register.css" scope="request"/>

<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="auth-page">
    <div class="auth-card">
        <div class="auth-logo">
            <i class="bi bi-bag-heart-fill"></i>
            <div class="auth-logo-text">Smart<span>Shop</span></div>
        </div>
        <div class="auth-title">Tạo tài khoản</div>

        <c:if test="${not empty error}">
            <div style="background:#fff3f3;border:1.5px solid #dc3545;color:#dc3545;border-radius:10px;padding:10px 14px;font-size:13px;margin-bottom:16px;">
                <i class="bi bi-exclamation-circle-fill me-1"></i>${error}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/register" method="post" id="registerForm" novalidate>
            <!-- Row 1: Fullname + Email -->
            <div class="row g-3 mb-0">
                <div class="col-md-6">
                    <label class="auth-label" for="fullname">Họ và tên <span class="text-danger">*</span></label>
                    <div class="auth-input-wrap">
                        <i class="bi bi-person-badge input-icon"></i>
                        <input type="text" id="fullname" name="fullname" class="auth-input" placeholder="Nguyễn Văn A" value="${param.fullname}" required>
                        <div class="valid-feedback"><i class="bi bi-check-circle-fill me-1"></i>Hợp lệ</div>
                        <div class="invalid-feedback">Vui lòng nhập họ và tên</div>
                    </div>
                </div>
                <div class="col-md-6">
                    <label class="auth-label" for="email">Email <span class="text-danger">*</span></label>
                    <div class="auth-input-wrap">
                        <i class="bi bi-envelope input-icon"></i>
                        <input type="email" id="email" name="email" class="auth-input" placeholder="example@gmail.com" value="${param.email}" required>
                        <div class="valid-feedback"><i class="bi bi-check-circle-fill me-1"></i>Email hợp lệ</div>
                        <div class="invalid-feedback">Email không hợp lệ</div>
                    </div>
                </div>
            </div>

            <!-- Row 2: Password + Confirm Password -->
            <div class="row g-3 mt-1">
                <div class="col-md-6">
                    <label class="auth-label" for="password">Mật khẩu <span class="text-danger">*</span></label>
                    <div class="auth-input-wrap">
                        <i class="bi bi-lock input-icon"></i>
                        <input type="password" id="password" name="password" class="auth-input" placeholder="Mật khẩu mạnh" required>
                        <button type="button" class="toggle-password" onclick="togglePwd('password', this)" aria-label="Hiện/ẩn mật khẩu"><i class="bi bi-eye"></i></button>
                    </div>
                    <div class="strength-bar-wrap"><div class="strength-bar" id="strengthBar"></div></div>
                    <div class="strength-label" id="strengthLabel">Nhập mật khẩu để kiểm tra độ mạnh</div>
                </div>
                <div class="col-md-6">
                    <label class="auth-label" for="confirmPassword">Xác nhận mật khẩu <span class="text-danger">*</span></label>
                    <div class="auth-input-wrap">
                        <i class="bi bi-lock-fill input-icon"></i>
                        <input type="password" id="confirmPassword" name="confirmPassword" class="auth-input" placeholder="Nhập lại mật khẩu" required>
                        <button type="button" class="toggle-password" onclick="togglePwd('confirmPassword', this)" aria-label="Hiện/ẩn mật khẩu"><i class="bi bi-eye"></i></button>
                        <div class="valid-feedback"><i class="bi bi-check-circle-fill me-1"></i>Mật khẩu khớp</div>
                        <div class="invalid-feedback">Mật khẩu không khớp</div>
                    </div>
                </div>
            </div>

            <!-- Terms -->
            <label class="terms-check">
                <input type="checkbox" id="terms" required>
                <span>Tôi đồng ý với <a href="#">Điều khoản dịch vụ</a> và <a href="#">Chính sách bảo mật</a> của SmartShop</span>
            </label>

            <button type="submit" class="btn-auth" id="btnRegister">
                <i class="bi bi-person-plus me-2"></i>Đăng ký tài khoản
            </button>
        </form>

        <div class="auth-footer">
            Đã có tài khoản? <a href="${pageContext.request.contextPath}/login">Đăng nhập</a>
        </div>
    </div>
</div>

<c:set var="extraJs" value="/assets/js/auth/register.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
