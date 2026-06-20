<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:set var="s" value="${order.status}"/>
<c:set var="step1Class" value="active"/>
<c:set var="step2Class" value=""/>
<c:set var="step3Class" value=""/>
<c:set var="step4Class" value=""/>

<c:if test="${s == 'CONFIRMED' or s == 'SHIPPING' or s == 'DELIVERED' or s == 'CANCELLED'}">
    <c:set var="step1Class" value="done"/>
</c:if>
<c:if test="${s == 'CONFIRMED'}">
    <c:set var="step2Class" value="active"/>
</c:if>
<c:if test="${s == 'SHIPPING' or s == 'DELIVERED'}">
    <c:set var="step2Class" value="done"/>
</c:if>
<c:if test="${s == 'SHIPPING'}">
    <c:set var="step3Class" value="active"/>
</c:if>
<c:if test="${s == 'DELIVERED'}">
    <c:set var="step3Class" value="done"/>
    <c:set var="step4Class" value="done"/>
</c:if>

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

<style>
/* Progress stepper */
.progress-stepper {
    background: #fff;
    border-radius: var(--radius, 12px);
    border: 1px solid var(--border, #e0e0e0);
    padding: 28px 32px;
    margin-bottom: 20px;
    overflow-x: auto;
}

.stepper-wrap {
    display: flex;
    align-items: flex-start;
    min-width: 500px;
}

.stepper-step {
    flex: 1;
    display: flex;
    flex-direction: column;
    align-items: center;
    position: relative;
}

.stepper-step:not(:last-child)::after {
    content: '';
    position: absolute;
    top: 21px;
    left: calc(50% + 22px);
    width: calc(100% - 44px);
    height: 2px;
    background: var(--border, #e0e0e0);
    z-index: 0;
}

.stepper-step.done:not(:last-child)::after {
    background: #28a745;
}

.stepper-step.active:not(:last-child)::after {
    background: linear-gradient(90deg, var(--primary, #f37021) 50%, var(--border, #e0e0e0) 50%);
}

.step-circle {
    width: 44px;
    height: 44px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 18px;
    border: 2px solid var(--border, #e0e0e0);
    background: #fff;
    color: var(--text-muted, #6c757d);
    position: relative;
    z-index: 1;
    transition: var(--transition, all 0.3s ease);
}

.stepper-step.done .step-circle {
    background: #28a745;
    border-color: #28a745;
    color: #fff;
}

.stepper-step.active .step-circle {
    background: var(--primary, #f37021);
    border-color: var(--primary, #f37021);
    color: #fff;
    box-shadow: 0 4px 12px rgba(243, 112, 33, .3);
}

.step-label {
    font-size: 12px;
    font-weight: 600;
    margin-top: 8px;
    text-align: center;
    color: var(--text-muted, #6c757d);
}

.stepper-step.done .step-label {
    color: #28a745;
}

.stepper-step.active .step-label {
    color: var(--primary, #f37021);
}

.step-time {
    font-size: 11px;
    color: var(--text-muted, #6c757d);
    text-align: center;
    margin-top: 2px;
}

@media (max-width: 576px) {
    .step-circle {
        width: 32px;
        height: 32px;
        font-size: 14px;
    }
    .step-label {
        font-size: 10px;
    }
    .step-time {
        font-size: 10px;
    }
    .progress-stepper {
        padding: 16px 12px;
    }
}
</style>