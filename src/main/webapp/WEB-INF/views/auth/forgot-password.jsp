<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="Quên mật khẩu — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/auth/forgot-password.css" scope="request"/>

<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="auth-page">
    <div class="auth-card">
        <c:choose>
            <c:when test="${not empty successMsg}">
                <!-- Success state -->
                <div class="success-state">
                    <div class="success-icon-wrap">
                        <i class="bi bi-envelope-check-fill" style="font-size:36px;color:#2E7D32;"></i>
                    </div>
                    <div class="success-title">Email đã được gửi!</div>
                    <p class="success-desc">
                        Chúng tôi đã gửi mật khẩu mới vào địa chỉ email của bạn.
                        Vui lòng kiểm tra hộp thư và đăng nhập với mật khẩu mới.
                    </p>
                    <a href="${pageContext.request.contextPath}/login" class="btn-auth"
                       style="display:inline-flex;align-items:center;justify-content:center;gap:8px;text-decoration:none;">
                        <i class="bi bi-box-arrow-in-right me-1"></i>Đăng nhập ngay
                    </a>
                </div>
            </c:when>
            <c:otherwise>
                <!-- Form state -->
                <div class="form-state">
                    <div class="auth-key-icon">
                        <i class="bi bi-key-fill" style="font-size:48px;"></i>
                    </div>
                    <div class="auth-title">Quên mật khẩu</div>
                    <p class="auth-desc">Nhập email đã đăng ký. Chúng tôi sẽ gửi mật khẩu mới về email của bạn.</p>

                    <c:if test="${not empty errorMsg}">
                    <div class="alert alert-danger d-flex align-items-center gap-2 mb-3"
                         style="border-radius:10px;font-size:13px;">
                        <i class="bi bi-exclamation-circle-fill"></i> ${errorMsg}
                    </div>
                    </c:if>

                    <form method="post" action="${pageContext.request.contextPath}/forgot-password">
                        <label class="auth-label" for="email">Email đăng ký</label>
                        <div class="auth-input-wrap">
                            <i class="bi bi-envelope input-icon"></i>
                            <input type="email" id="email" name="email" class="auth-input"
                                   placeholder="Nhập email của bạn"
                                   value="${param.email}" required>
                        </div>
                        <button type="submit" class="btn-auth">
                            <i class="bi bi-send me-1"></i>Lấy lại mật khẩu
                        </button>
                    </form>

                    <div class="back-link">
                        <a href="${pageContext.request.contextPath}/login">
                            <i class="bi bi-arrow-left me-1"></i>Quay về đăng nhập
                        </a>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
