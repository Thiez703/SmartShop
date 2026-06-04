<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="403 — Không có quyền truy cập" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/error-404.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="error-page">
    <div>
        <div class="error-icon">
            <i class="bi bi-shield-lock" style="font-size:80px;"></i>
        </div>
        <div class="error-code">403</div>
        <div class="error-title">Không có quyền truy cập</div>
        <p class="error-desc">Bạn không có quyền truy cập vào trang này. Chỉ quản trị viên mới được phép vào khu vực này.</p>
        <a href="${pageContext.request.contextPath}/home" class="btn-home">
            <i class="bi bi-house me-1"></i> Về trang chủ
        </a>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
