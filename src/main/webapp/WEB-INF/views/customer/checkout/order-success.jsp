<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Đặt hàng thành công — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/order-success.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<c:set var="ctx" value="${pageContext.request.contextPath}"/>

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
            Mã đơn: <strong>SS-${order.id}</strong>
        </div>

        <!-- Tóm tắt -->
        <div class="order-summary">
            <div class="order-summary-row">
                <span class="label"><i class="bi bi-geo-alt-fill"></i>Giao đến</span>
                <span class="value">
                    <c:choose>
                        <c:when test="${not empty order.address}">
                            ${order.address.detail}, ${order.address.district}, ${order.address.province}
                        </c:when>
                        <c:otherwise>—</c:otherwise>
                    </c:choose>
                </span>
            </div>
            <div class="order-summary-row">
                <span class="label"><i class="bi bi-cash-coin"></i>Thanh toán</span>
                <span class="value">COD — Thanh toán khi nhận hàng</span>
            </div>
            <div class="order-summary-row">
                <span class="label"><i class="bi bi-truck"></i>Dự kiến giao</span>
                <span class="value">3 — 5 ngày làm việc</span>
            </div>
            <hr style="margin:12px 0;">
            <div class="order-summary-row total-row">
                <span class="label"><i class="bi bi-receipt"></i>Tổng tiền</span>
                <span class="value">
                    <fmt:formatNumber value="${order.totalPrice}" type="number" groupingUsed="true"/>₫
                </span>
            </div>
        </div>

        <!-- Actions -->
        <div class="action-btns">
            <a href="${ctx}/orders/detail?id=${order.id}" class="btn-primary-action">
                <i class="bi bi-receipt me-1"></i>Xem đơn hàng
            </a>
            <a href="${ctx}/" class="btn-outline-action">
                <i class="bi bi-house me-1"></i>Về trang chủ
            </a>
        </div>

        <!-- Thông báo email -->
        <c:if test="${not empty sessionUser.email}">
        <div class="email-note">
            <i class="bi bi-envelope-check me-1 text-success"></i>
            Email xác nhận đã được gửi tới <strong>${sessionUser.email}</strong>
        </div>
        </c:if>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
