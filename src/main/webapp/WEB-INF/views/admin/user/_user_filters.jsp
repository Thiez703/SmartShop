<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<form method="GET" action="${pageContext.request.contextPath}/admin/users" class="filter-bar">
    <div class="search-wrap">
        <i class="bi bi-search"></i>
        <input type="text" name="keyword" class="filter-input"
               placeholder="Tìm email..."
               value="${keyword}">
    </div>
    <select name="role" class="filter-input" onchange="this.form.submit()" style="cursor:pointer;min-width:140px;">
        <option value="">Tất cả vai trò</option>
        <option value="customer" ${roleFilter == 'customer' ? 'selected' : ''}>Khách hàng</option>
        <option value="admin"    ${roleFilter == 'admin'    ? 'selected' : ''}>Quản trị viên</option>
    </select>
    <select name="status" class="filter-input" onchange="this.form.submit()" style="cursor:pointer;min-width:140px;">
        <option value="">Tất cả trạng thái</option>
        <option value="active" ${statusFilter == 'active' ? 'selected' : ''}>Hoạt động</option>
        <option value="locked" ${statusFilter == 'locked' ? 'selected' : ''}>Đã khóa</option>
    </select>
    <button type="submit" class="btn btn-primary btn-sm" style="border-radius:8px;font-size:13px;padding:7px 16px;">
        <i class="bi bi-search me-1"></i>Tìm
    </button>
</form>