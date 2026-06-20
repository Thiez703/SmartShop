<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- Status tabs — lọc theo trạng thái đơn hàng -->
<div class="status-tabs">
    <a class="status-tab ${empty statusFilter ? 'active' : ''}"
       href="${ctx}/orders">Tất cả</a>
    <a class="status-tab ${'PENDING'   eq statusFilter ? 'active' : ''}"
       href="${ctx}/orders?status=PENDING"><i class="bi bi-clock me-1"></i>Chờ xác nhận</a>
    <a class="status-tab ${'CONFIRMED' eq statusFilter ? 'active' : ''}"
       href="${ctx}/orders?status=CONFIRMED"><i class="bi bi-check-circle me-1"></i>Đã xác nhận</a>
    <a class="status-tab ${'SHIPPING'  eq statusFilter ? 'active' : ''}"
       href="${ctx}/orders?status=SHIPPING"><i class="bi bi-truck me-1"></i>Đang giao</a>
    <a class="status-tab ${'DELIVERED' eq statusFilter ? 'active' : ''}"
       href="${ctx}/orders?status=DELIVERED"><i class="bi bi-bag-check me-1"></i>Đã giao</a>
    <a class="status-tab ${'CANCELLED' eq statusFilter ? 'active' : ''}"
       href="${ctx}/orders?status=CANCELLED"><i class="bi bi-x-circle me-1"></i>Đã hủy</a>
</div>
