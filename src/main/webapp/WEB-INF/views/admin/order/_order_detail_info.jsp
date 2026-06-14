<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- Delivery info -->
<div class="detail-section">
    <div class="detail-section-title">
        <i class="bi bi-geo-alt-fill text-primary"></i>Thông tin giao hàng
    </div>
    <c:choose>
        <c:when test="${not empty order.address}">
            <div class="info-row">
                <span class="info-label">Người nhận</span>
                <span class="info-value">${order.address.fullname} — ${order.address.phone}</span>
            </div>
            <div class="info-row">
                <span class="info-label">Địa chỉ</span>
                <span class="info-value">
                    ${order.address.detail}, ${order.address.district}, ${order.address.province}
                </span>
            </div>
        </c:when>
        <c:otherwise>
            <p class="text-muted" style="font-size:13px;">Chưa có thông tin địa chỉ.</p>
        </c:otherwise>
    </c:choose>
</div>

<%-- Lý do hủy --%>
<c:if test="${order.status == 'CANCELLED' and not empty order.cancelReason}">
<div class="alert alert-danger" style="border-radius:10px;font-size:14px;">
    <i class="bi bi-x-circle me-2"></i>
    <strong>Lý do hủy:</strong> ${order.cancelReason}
</div>
</c:if>