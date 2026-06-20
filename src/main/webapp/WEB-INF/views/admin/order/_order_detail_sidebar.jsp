<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- Order summary -->
<div class="detail-section">
    <div class="detail-section-title">
        <i class="bi bi-info-circle text-primary"></i>Thông tin đơn hàng
    </div>
    <div class="info-row">
        <span class="info-label">Mã đơn</span>
        <span class="info-value"><strong>#SS-${order.id}</strong></span>
    </div>
    <div class="info-row">
        <span class="info-label">Khách hàng</span>
        <span class="info-value">${order.user.fullname}</span>
    </div>
    <div class="info-row">
        <span class="info-label">Email</span>
        <span class="info-value">${order.user.email}</span>
    </div>
    <div class="info-row">
        <span class="info-label">Ngày đặt</span>
        <span class="info-value">${order.formattedCreatedAt}</span>
    </div>
    <div class="info-row">
        <span class="info-label">Trạng thái</span>
        <span class="info-value">
            <c:choose>
                <c:when test="${order.status == 'PENDING'}"><span class="status-badge badge-pending"><i class="bi bi-clock"></i>Chờ xác nhận</span></c:when>
                <c:when test="${order.status == 'CONFIRMED'}"><span class="status-badge badge-confirmed"><i class="bi bi-check-circle"></i>Đã xác nhận</span></c:when>
                <c:when test="${order.status == 'SHIPPING'}"><span class="status-badge badge-shipping"><i class="bi bi-truck"></i>Đang giao</span></c:when>
                <c:when test="${order.status == 'DELIVERED'}"><span class="status-badge badge-delivered"><i class="bi bi-bag-check"></i>Đã giao</span></c:when>
                <c:when test="${order.status == 'CANCELLED'}"><span class="status-badge badge-cancelled"><i class="bi bi-x-circle"></i>Đã hủy</span></c:when>
            </c:choose>
        </span>
    </div>
    <div class="info-row">
        <span class="info-label">Thanh toán</span>
        <span class="info-value">COD — ${order.status == 'DELIVERED' ? 'Đã thanh toán' : 'Chưa thanh toán'}</span>
    </div>
</div>

<!-- Update status -->
<c:if test="${order.status != 'DELIVERED' and order.status != 'CANCELLED'}">
<div class="detail-section">
    <div class="detail-section-title">
        <i class="bi bi-arrow-repeat text-primary"></i>Cập nhật trạng thái
    </div>
    <form action="${ctx}/admin/orders" method="POST">
        <input type="hidden" name="action" value="updateStatus">
        <input type="hidden" name="id" value="${order.id}">
        <select name="status" class="form-select form-select-sm mb-3" style="border-radius:8px;font-size:13px;">
            <c:choose>
                <c:when test="${order.status == 'PENDING'}">
                    <option value="CONFIRMED">Đã xác nhận</option>
                    <option value="CANCELLED">Hủy đơn</option>
                </c:when>
                <c:when test="${order.status == 'CONFIRMED'}">
                    <option value="SHIPPING">Đang giao</option>
                    <option value="CANCELLED">Hủy đơn</option>
                </c:when>
                <c:when test="${order.status == 'SHIPPING'}">
                    <option value="DELIVERED">Đã giao</option>
                </c:when>
            </c:choose>
        </select>
        <button type="submit" class="btn btn-primary btn-sm w-100" style="border-radius:8px;font-size:13px;">
            <i class="bi bi-check-lg me-1"></i>Lưu thay đổi
        </button>
    </form>
</div>
</c:if>