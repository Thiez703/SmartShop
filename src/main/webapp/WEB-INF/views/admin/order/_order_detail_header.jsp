<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="admin-topbar">
    <div class="topbar-title">
        <a href="${ctx}/admin/orders" class="text-decoration-none text-muted me-2">
            <i class="bi bi-arrow-left"></i>
        </a>
        <i class="bi bi-receipt me-2 text-primary"></i>Chi tiết đơn hàng
        <span class="ms-2 text-muted" style="font-size:14px;font-weight:500;">#SS-${order.id}</span>
    </div>
</div>

<%-- Alert messages --%>
<c:if test="${not empty param.success}">
    <div class="alert alert-success alert-dismissible fade show" style="border-radius:10px;font-size:14px;">
        <i class="bi bi-check-circle me-2"></i>Cập nhật trạng thái thành công.
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>
<c:if test="${not empty param.error}">
    <div class="alert alert-danger alert-dismissible fade show" style="border-radius:10px;font-size:14px;">
        <i class="bi bi-exclamation-circle me-2"></i>Có lỗi xảy ra, vui lòng thử lại.
        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
</c:if>