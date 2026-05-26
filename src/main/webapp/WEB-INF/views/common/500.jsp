<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="500 — Lỗi máy chủ" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/error-500.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="error-page">
    <div>
        <div class="error-icon">
            <i class="bi bi-exclamation-triangle-fill" style="font-size:80px;"></i>
        </div>
        <div class="error-code">500</div>
        <div class="error-title">Lỗi máy chủ</div>
        <p class="error-desc">Đã có lỗi xảy ra phía máy chủ. Vui lòng thử lại sau ít phút hoặc quay về trang chủ.</p>
        <%
            Throwable ex = (Throwable) request.getAttribute("javax.servlet.error.exception");
            if (ex != null) {
                java.io.StringWriter sw = new java.io.StringWriter();
                ex.printStackTrace(new java.io.PrintWriter(sw));
        %>
        <pre style="text-align:left;background:#111;color:#f88;padding:16px;border-radius:8px;font-size:12px;overflow:auto;max-height:400px;margin-top:16px;"><%=sw.toString()%></pre>
        <% } %>

        <div class="btn-group-error">
            <button class="btn-retry" onclick="window.location.reload()">
                <i class="bi bi-arrow-clockwise me-1"></i> Thử lại
            </button>
            <a href="${pageContext.request.contextPath}/" class="btn-home-outline">
                <i class="bi bi-house me-1"></i> Về trang chủ
            </a>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
