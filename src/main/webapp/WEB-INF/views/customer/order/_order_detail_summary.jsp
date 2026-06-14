<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="summary-box">
    <div class="summary-title"><i class="bi bi-receipt me-2"></i>Tóm tắt giá</div>
    <div class="summary-row">
        <span class="label">Tổng sản phẩm</span>
        <span><fmt:formatNumber value="${order.totalPrice}" type="number" groupingUsed="true"/>₫</span>
    </div>
    <div class="summary-row">
        <span class="label">Phí vận chuyển</span>
        <span style="color:#2E7D32;">Miễn phí</span>
    </div>
    <div class="summary-row total">
        <span class="label" style="font-weight:700;">Tổng cộng</span>
        <span class="value">
            <fmt:formatNumber value="${order.totalPrice}" type="number" groupingUsed="true"/>₫
        </span>
    </div>

    <%-- Xác nhận đã nhận: chỉ khi SHIPPING --%>
    <c:if test="${order.status == 'SHIPPING'}">
    <button class="btn-success-outline" data-order-id="${order.id}">
        <i class="bi bi-bag-check me-1"></i>Đã nhận hàng
    </button>
    </c:if>

    <%-- Hủy đơn: chỉ khi PENDING hoặc CONFIRMED --%>
    <c:if test="${order.status == 'PENDING' or order.status == 'CONFIRMED'}">
    <button class="btn btn-outline-danger w-100 mt-2" style="border-radius:10px;font-size:14px;"
            data-bs-toggle="modal" data-bs-target="#cancelModal">
        <i class="bi bi-x-circle me-1"></i>Hủy đơn hàng
    </button>
    </c:if>
</div>