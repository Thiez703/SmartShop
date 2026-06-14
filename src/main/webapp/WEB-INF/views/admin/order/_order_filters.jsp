<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- Filter bar -->
<form method="GET" action="${pageContext.request.contextPath}/admin/orders" class="filter-bar">
    <div class="search-wrap">
        <i class="bi bi-search"></i>
        <input type="text" name="keyword" class="filter-input"
               placeholder="Tìm mã đơn, tên khách..."
               value="${not empty keyword ? keyword : ''}">
    </div>
    <select name="status" class="filter-select" onchange="this.form.submit()">
        <option value="">Tất cả trạng thái</option>
        <option value="PENDING"   ${status == 'PENDING'   ? 'selected' : ''}>Chờ xác nhận</option>
        <option value="CONFIRMED" ${status == 'CONFIRMED' ? 'selected' : ''}>Đã xác nhận</option>
        <option value="SHIPPING"  ${status == 'SHIPPING'  ? 'selected' : ''}>Đang giao</option>
        <option value="DELIVERED" ${status == 'DELIVERED' ? 'selected' : ''}>Đã giao</option>
        <option value="CANCELLED" ${status == 'CANCELLED' ? 'selected' : ''}>Đã hủy</option>
    </select>
    <button type="submit" class="btn btn-primary btn-sm">
        <i class="bi bi-search me-1"></i>Tìm
    </button>
</form>