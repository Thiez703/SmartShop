<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- Progress Stepper (ẩn nếu đơn bị hủy) --%>
<c:if test="${order.status != 'CANCELLED'}">
<div class="progress-stepper">
    <div class="stepper-wrap">
        <div class="stepper-step ${step1Class}">
            <div class="step-circle"><i class="bi bi-bag-plus"></i></div>
            <div class="step-label">Đặt hàng</div>
            <div class="step-time">${order.createdAt}</div>
        </div>
        <div class="stepper-step ${step2Class}">
            <div class="step-circle"><i class="bi bi-check-circle"></i></div>
            <div class="step-label">Xác nhận</div>
            <div class="step-time">&nbsp;</div>
        </div>
        <div class="stepper-step ${step3Class}">
            <div class="step-circle"><i class="bi bi-truck"></i></div>
            <div class="step-label">Đang giao</div>
            <div class="step-time">&nbsp;</div>
        </div>
        <div class="stepper-step ${step4Class}">
            <div class="step-circle"><i class="bi bi-house-check"></i></div>
            <div class="step-label">Đã giao</div>
            <div class="step-time">&nbsp;</div>
        </div>
    </div>
</div>
</c:if>

<%-- Lý do hủy --%>
<c:if test="${order.status == 'CANCELLED' and not empty order.cancelReason}">
<div class="alert alert-danger" style="border-radius:12px;font-size:14px;">
    <i class="bi bi-info-circle me-2"></i>
    <strong>Lý do hủy:</strong> ${order.cancelReason}
</div>
</c:if>