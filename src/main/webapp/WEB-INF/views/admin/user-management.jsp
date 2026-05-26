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
                            <tr>
                                <td>1</td>
                                <td><div class="user-avatar" style="background:var(--primary);">N</div></td>
                                <td><strong>nguyenvan</strong></td><td>nguyenvan@email.com</td>
                                <td><span class="badge-role-admin"><i class="bi bi-shield-fill me-1"></i>Admin</span></td>
                                <td><span class="badge-active"><i class="bi bi-check-circle me-1"></i>Hoạt động</span></td>
                                <td>01/01/2025</td>
                                <td>
                                    <button class="btn-icon edit" title="Sửa"><i class="bi bi-pencil-square"></i></button>
                                    <button class="btn-icon lock" title="Khóa"><i class="bi bi-lock"></i></button>
                                </td>
                            </tr>
                            <c:forEach begin="2" end="10" var="i">
                            <tr>
                                <td>${i}</td>
                                <td><div class="user-avatar" style="background:var(--secondary);">U</div></td>
                                <td><strong>user${i}name</strong></td>
                                <td>user${i}@email.com</td>
                                <td><span class="badge-role-user"><i class="bi bi-person me-1"></i>Khách hàng</span></td>
                                <td>
                                    <c:choose>
                                        <c:when test="${i % 5 == 0}"><span class="badge-locked"><i class="bi bi-lock me-1"></i>Đã khóa</span></c:when>
                                        <c:otherwise><span class="badge-active"><i class="bi bi-check-circle me-1"></i>Hoạt động</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td>0${i}/04/2025</td>
                                <td>
                                    <button class="btn-icon edit" title="Sửa"><i class="bi bi-pencil-square"></i></button>
                                    <c:choose>
                                        <c:when test="${i % 5 == 0}">
                                            <button class="btn-icon unlock" title="Mở khóa"><i class="bi bi-unlock"></i></button>
                                        </c:when>
                                        <c:otherwise>
                                            <button class="btn-icon lock" title="Khóa"><i class="bi bi-lock"></i></button>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
                <div class="admin-paging">
                    <button class="page-btn-sm">|&lt;</button>
                    <button class="page-btn-sm">&lt;</button>
                    <button class="page-btn-sm active">1</button>
                    <button class="page-btn-sm">2</button>
                    <button class="page-btn-sm">3</button>
                    <button class="page-btn-sm">&gt;</button>
                    <button class="page-btn-sm">&gt;|</button>
                    <span style="font-size:12px;color:var(--text-muted);margin-left:8px;">Tổng 3.127 người dùng</span>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
