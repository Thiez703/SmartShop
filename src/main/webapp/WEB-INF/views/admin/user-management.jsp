<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="activePage" value="users" scope="request"/>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Quản lý người dùng — SmartShop Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-sidebar.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/user-management.css">
</head>
<body>
<div class="admin-layout">
    <jsp:include page="/WEB-INF/views/admin/layout/admin-sidebar.jsp"/>
    <div class="admin-main">
        <div class="admin-topbar">
            <div class="topbar-title"><i class="bi bi-people me-2 text-primary"></i>Quản lý người dùng</div>
        </div>
        <div class="admin-content">
            <div class="filter-bar">
                <div class="search-wrap">
                    <i class="bi bi-search"></i>
                    <input type="text" class="filter-input" placeholder="Tìm username, email...">
                </div>
                <select class="filter-input" style="cursor:pointer;min-width:140px;">
                    <option>Tất cả vai trò</option>
                    <option>Khách hàng</option>
                    <option>Quản trị viên</option>
                </select>
                <select class="filter-input" style="cursor:pointer;min-width:140px;">
                    <option>Tất cả trạng thái</option>
                    <option>Hoạt động</option>
                    <option>Đã khóa</option>
                </select>
            </div>
            <div class="card-box">
                <div style="overflow-x:auto;">
                    <table class="admin-table">
                        <thead><tr><th>#</th><th>Avatar</th><th>Username</th><th>Email</th><th>Vai trò</th><th>Trạng thái</th><th>Ngày tạo</th><th>Hành động</th></tr></thead>
                        <tbody>
                            <c:forEach var="u" items="${users}">
                            <tr>
                                <td>${u.id}</td>
                                <td>
                                    <div class="user-avatar" style="background:var(--primary);">
                                        <c:out value="${u.fullname.substring(0, 1).toUpperCase()}"/>
                                    </div>
                                </td>
                                <td><strong><c:out value="${u.username}"/></strong></td>
                                <td><c:out value="${u.email}"/></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${u.admin}"><span class="badge-role-admin"><i class="bi bi-shield-fill me-1"></i>Admin</span></c:when>
                                        <c:otherwise><span class="badge-role-user"><i class="bi bi-person me-1"></i>Khách hàng</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${u.active}"><span class="badge-active"><i class="bi bi-check-circle me-1"></i>Hoạt động</span></c:when>
                                        <c:otherwise><span class="badge-locked"><i class="bi bi-lock me-1"></i>Đã khóa</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td><c:out value="${u.formattedCreatedAt}"/></td>

                                <td>
                                    <button class="btn-icon edit" title="Sửa"><i class="bi bi-pencil-square"></i></button>
                                    <form action="${pageContext.request.contextPath}/admin/users" method="POST" style="display:inline;">
                                        <input type="hidden" name="action" value="toggleStatus">
                                        <input type="hidden" name="id" value="${u.id}">
                                        <input type="hidden" name="active" value="${!u.active}">
                                        <button type="submit" class="btn-icon ${u.active ? 'lock' : 'unlock'}" 
                                                title="${u.active ? 'Khóa' : 'Mở khóa'}">
                                            <i class="bi ${u.active ? 'bi-lock' : 'bi-unlock'}"></i>
                                        </button>
                                    </form>
                                </td>
                            </tr>
                            </c:forEach>
                            <c:if test="${empty users}">
                                <tr><td colspan="8" class="text-center py-4 text-muted">Không có người dùng nào.</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
                <c:if test="${totalPages > 1}">
                <div class="admin-paging">
                    <a href="?page=1" class="page-btn-sm ${currentPage == 1 ? 'disabled' : ''}">|&lt;</a>
                    <a href="?page=${currentPage - 1}" class="page-btn-sm ${currentPage == 1 ? 'disabled' : ''}">&lt;</a>
                    <c:forEach begin="1" end="${totalPages}" var="p">
                        <c:if test="${p >= currentPage - 2 && p <= currentPage + 2}">
                            <a href="?page=${p}" class="page-btn-sm ${p == currentPage ? 'active' : ''}">${p}</a>
                        </c:if>
                    </c:forEach>
                    <a href="?page=${currentPage + 1}" class="page-btn-sm ${currentPage == totalPages ? 'disabled' : ''}">&gt;</a>
                    <a href="?page=${totalPages}" class="page-btn-sm ${currentPage == totalPages ? 'disabled' : ''}">&gt;|</a>
                    <span style="font-size:12px;color:var(--text-muted);margin-left:8px;">Trang ${currentPage}/${totalPages}</span>
                </div>
                </c:if>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
