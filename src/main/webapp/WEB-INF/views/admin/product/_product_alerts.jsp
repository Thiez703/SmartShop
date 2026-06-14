<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- ── Alerts ── --%>
<c:if test="${not empty param.success}">
<div class="alert alert-success alert-dismissible fade show mb-3" role="alert">
    <i class="bi bi-check-circle-fill me-2"></i>
    <c:choose>
        <c:when test="${param.success eq 'add'}">Thêm sản phẩm thành công!</c:when>
        <c:when test="${param.success eq 'edit'}">Cập nhật sản phẩm thành công!</c:when>
        <c:when test="${param.success eq 'delete'}">Xóa / ngừng bán sản phẩm thành công!</c:when>
        <c:otherwise>Thao tác thành công!</c:otherwise>
    </c:choose>
    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
</div>
</c:if>
<c:if test="${not empty param.error}">
<div class="alert alert-danger alert-dismissible fade show mb-3" role="alert">
    <i class="bi bi-exclamation-circle-fill me-2"></i>
    <c:choose>
        <c:when test="${param.error eq 'invalid_input'}">Dữ liệu không hợp lệ. Vui lòng kiểm tra lại.</c:when>
        <c:when test="${param.error eq 'not_found'}">Sản phẩm không tồn tại.</c:when>
        <c:otherwise>Đã xảy ra lỗi. Vui lòng thử lại.</c:otherwise>
    </c:choose>
    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
</div>
</c:if>