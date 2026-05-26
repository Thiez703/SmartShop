<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="404 — Trang không tìm thấy" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/error-404.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="error-page">
    <div>
        <div class="error-icon">
            <i class="bi bi-search" style="font-size:80px;"></i>
        </div>
        <div class="error-code">404</div>
        <div class="error-title">Trang không tìm thấy</div>
        <p class="error-desc">Trang bạn đang tìm kiếm không tồn tại hoặc đã bị di chuyển đến địa chỉ khác.</p>
        <a href="${pageContext.request.contextPath}/" class="btn-home">
            <i class="bi bi-house me-1"></i> Về trang chủ
        </a>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
