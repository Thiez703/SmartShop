<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- Status tabs — lọc theo trạng thái đơn hàng -->
<div class="status-tabs">
    <button class="status-tab ${empty statusFilter ? 'active' : ''}"
            onclick="filterStatus('')">Tất cả</button>
    <button class="status-tab ${'PENDING'   eq statusFilter ? 'active' : ''}"
            onclick="filterStatus('PENDING')"><i class="bi bi-clock me-1"></i>Chờ xác nhận</button>
    <button class="status-tab ${'CONFIRMED' eq statusFilter ? 'active' : ''}"
            onclick="filterStatus('CONFIRMED')"><i class="bi bi-check-circle me-1"></i>Đã xác nhận</button>
    <button class="status-tab ${'SHIPPING'  eq statusFilter ? 'active' : ''}"
            onclick="filterStatus('SHIPPING')"><i class="bi bi-truck me-1"></i>Đang giao</button>
    <button class="status-tab ${'DELIVERED' eq statusFilter ? 'active' : ''}"
            onclick="filterStatus('DELIVERED')"><i class="bi bi-bag-check me-1"></i>Đã giao</button>
    <button class="status-tab ${'CANCELLED' eq statusFilter ? 'active' : ''}"
            onclick="filterStatus('CANCELLED')"><i class="bi bi-x-circle me-1"></i>Đã hủy</button>
</div>