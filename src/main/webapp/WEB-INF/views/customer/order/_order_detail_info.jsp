<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- Delivery info -->
<div class="detail-card">
    <div class="detail-card-title"><i class="bi bi-geo-alt-fill text-primary"></i>Thông tin giao hàng</div>
    <div class="info-block">
        <c:if test="${not empty order.address}">
        <div class="info-row">
            <span class="info-label"><i class="bi bi-person me-1"></i>Người nhận</span>
            <span class="info-value">${order.address.fullname} — ${order.address.phone}</span>
        </div>
        <div class="info-row">
            <span class="info-label"><i class="bi bi-geo-alt-fill me-1"></i>Địa chỉ</span>
            <span class="info-value">
                ${order.address.detail}, ${order.address.district}, ${order.address.province}
            </span>
        </div>
        </c:if>
        <c:if test="${empty order.address}">
        <div class="info-row">
            <span class="info-value" style="color:var(--text-muted);">Chưa có thông tin địa chỉ</span>
        </div>
        </c:if>
    </div>
</div>

<!-- Payment info -->
<div class="detail-card">
    <div class="detail-card-title"><i class="bi bi-cash-coin text-primary"></i>Phương thức thanh toán</div>
    <div class="info-block">
        <div class="info-row">
            <span class="info-label"><i class="bi bi-cash-coin me-1"></i>Hình thức</span>
            <span class="info-value">COD — Thanh toán khi nhận hàng</span>
        </div>
        <div class="info-row">
            <span class="info-label"><i class="bi bi-check-circle me-1"></i>Trạng thái</span>
            <span class="info-value" style="color:#F57F17;font-weight:600;">
                ${order.status == 'DELIVERED' ? 'Đã thanh toán' : 'Chưa thanh toán'}
            </span>
        </div>
    </div>
</div>