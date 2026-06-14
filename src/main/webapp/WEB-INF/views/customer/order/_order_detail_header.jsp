<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- Heading -->
<div class="d-flex align-items-center justify-content-between flex-wrap gap-3 mb-4">
    <div>
        <div class="page-heading">
            <i class="bi bi-receipt"></i> Chi tiết đơn hàng
            <span style="font-size:14px;font-weight:500;color:var(--text-muted);">#SS-${order.id}</span>
        </div>
        <div style="font-size:13px;color:var(--text-muted);">Đặt ngày ${order.createdAt}</div>
    </div>
    <%-- Badge trạng thái --%>
    <c:choose>
        <c:when test="${order.status == 'PENDING'}">
            <span class="order-status-badge badge-pending"><i class="bi bi-clock"></i>Chờ xác nhận</span>
        </c:when>
        <c:when test="${order.status == 'CONFIRMED'}">
            <span class="order-status-badge badge-confirmed"><i class="bi bi-check-circle"></i>Đã xác nhận</span>
        </c:when>
        <c:when test="${order.status == 'SHIPPING'}">
            <span class="order-status-badge badge-shipping"><i class="bi bi-truck"></i>Đang giao hàng</span>
        </c:when>
        <c:when test="${order.status == 'DELIVERED'}">
            <span class="order-status-badge badge-delivered"><i class="bi bi-bag-check"></i>Đã giao hàng</span>
        </c:when>
        <c:when test="${order.status == 'CANCELLED'}">
            <span class="order-status-badge badge-cancelled"><i class="bi bi-x-circle"></i>Đã hủy</span>
        </c:when>
    </c:choose>
</div>