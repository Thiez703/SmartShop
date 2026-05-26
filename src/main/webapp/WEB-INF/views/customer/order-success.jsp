<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Đặt hàng thành công — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/order-success.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<div class="success-page">
    <div class="success-card">
        <!-- Icon -->
        <div class="success-icon-wrap">
            <i class="bi bi-check-circle-fill" style="font-size:56px;color:#2E7D32;"></i>
        </div>
        <div class="success-title">Đặt hàng thành công!</div>
        <p class="success-sub">Cảm ơn bạn đã mua sắm tại SmartShop. Đơn hàng của bạn đang được xử lý.</p>

        <!-- Mã đơn -->
        <div class="order-code">
            <i class="bi bi-hash"></i>
            Mã đơn: <strong>SS-2025052501</strong>
        </div>

        <!-- Tóm tắt -->
        <div class="order-summary">
            <div class="order-summary-row">
                <span class="label"><i class="bi bi-geo-alt-fill"></i>Giao đến</span>
                <span class="value">17 Duy Tân, Cầu Giấy, Hà Nội</span>
            </div>
            <div class="order-summary-row">
                <span class="label"><i class="bi bi-cash-coin"></i>Thanh toán</span>
                <span class="value">COD — Thanh toán khi nhận hàng</span>
            </div>
            <div class="order-summary-row">
                <span class="label"><i class="bi bi-truck"></i>Dự kiến giao</span>
                <span class="value">26/05/2025 — 28/05/2025</span>
            </div>
            <hr style="margin:12px 0;">
            <div class="order-summary-row total-row">
                <span class="label"><i class="bi bi-receipt"></i>Tổng tiền</span>
                <span class="value">29.070.000₫</span>
            </div>
        </div>

        <!-- Actions -->
        <div class="action-btns">
            <a href="${pageContext.request.contextPath}/orders/detail?id=1" class="btn-primary-action">
                <i class="bi bi-receipt me-1"></i>Xem đơn hàng
            </a>
            <a href="${pageContext.request.contextPath}/" class="btn-outline-action">
                <i class="bi bi-house me-1"></i>Về trang chủ
            </a>
        </div>

        <div class="email-note">
            <i class="bi bi-envelope-check me-1 text-success"></i>
            Email xác nhận đã được gửi tới <strong>nguyenvan@email.com</strong>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
