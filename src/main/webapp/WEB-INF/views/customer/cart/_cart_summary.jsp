<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="summary-box">
    <div class="summary-title"><i class="bi bi-receipt me-2"></i>Tóm tắt đơn hàng</div>

    <div class="summary-row">
        <span class="label summary-count-label">Tạm tính (${itemCount} sản phẩm)</span>
        <span class="value summary-subtotal-val">
            <fmt:formatNumber value="${cartTotal}" type="number" groupingUsed="true"/>₫
        </span>
    </div>
    <div class="summary-row">
        <span class="label">Phí vận chuyển</span>
        <span class="value" style="color:#2E7D32;">Miễn phí</span>
    </div>
    <div class="summary-row">
        <span class="label">Giảm giá</span>
        <span class="value" style="color:var(--primary);">-0₫</span>
    </div>
    <div class="summary-row total">
        <span class="label">Tổng cộng</span>
        <span class="value summary-total-val">
            <fmt:formatNumber value="${cartTotal}" type="number" groupingUsed="true"/>₫
        </span>
    </div>

    <button type="button"
            class="btn-checkout ${empty cartItems ? 'disabled' : ''}"
            onclick="doCheckout()">
        <i class="bi bi-credit-card me-2"></i>Tiến hành thanh toán
    </button>
    <div class="secure-note">
        <i class="bi bi-shield-lock me-1"></i>Thanh toán an toàn &amp; bảo mật
    </div>
</div>