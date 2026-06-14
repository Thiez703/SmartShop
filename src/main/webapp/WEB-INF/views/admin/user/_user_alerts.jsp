<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:if test="${not empty param.success}">
<div class="alert alert-success d-flex align-items-center gap-2 mb-3" style="border-radius:10px;font-size:13px;">
    <i class="bi bi-check-circle-fill"></i>
    <c:choose>
        <c:when test="${param.success eq 'status_updated'}">Cập nhật trạng thái thành công.</c:when>
        <c:when test="${param.success eq 'user_updated'}">Cập nhật thông tin người dùng thành công.</c:when>
        <c:otherwise>Thao tác thành công.</c:otherwise>
    </c:choose>
</div>
</c:if>
<c:if test="${not empty param.error}">
<div class="alert alert-danger d-flex align-items-center gap-2 mb-3" style="border-radius:10px;font-size:13px;">
    <i class="bi bi-exclamation-circle-fill"></i>Có lỗi xảy ra. Vui lòng thử lại.
</div>
</c:if>
<%
    String userEditError = (String) session.getAttribute("userEditError");
    if (userEditError != null) {
        session.removeAttribute("userEditError");
%>
<div class="alert alert-danger d-flex align-items-center gap-2 mb-3" style="border-radius:10px;font-size:13px;">
    <i class="bi bi-exclamation-circle-fill"></i><%= userEditError %>
</div>
<% } %>