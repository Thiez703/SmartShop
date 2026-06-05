<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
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

            <c:if test="${not empty param.success}">
            <div class="alert alert-success d-flex align-items-center gap-2 mb-3" style="border-radius:10px;font-size:13px;">
                <i class="bi bi-check-circle-fill"></i>
                <c:choose>
                    <c:when test="${param.success eq 'status_updated'}">Cập nhật trạng thái thành công.</c:when>
                    <c:when test="${param.success eq 'user_updated'}">Cập nhật thông tin người dùng thành công.</c:when>
                    <c:otherwise>Thao tác thành công.</c:otherwise>
                </c:choose>
            </div>
            </c:if>
            <c:if test="${not empty param.error}">
            <div class="alert alert-danger d-flex align-items-center gap-2 mb-3" style="border-radius:10px;font-size:13px;">
                <i class="bi bi-exclamation-circle-fill"></i>Có lỗi xảy ra. Vui lòng thử lại.
            </div>
            </c:if>
            <%
                String userEditError = (String) session.getAttribute("userEditError");
                if (userEditError != null) {
                    session.removeAttribute("userEditError");
            %>
            <div class="alert alert-danger d-flex align-items-center gap-2 mb-3" style="border-radius:10px;font-size:13px;">
                <i class="bi bi-exclamation-circle-fill"></i><%= userEditError %>
            </div>
            <% } %>

            <form method="GET" action="" class="filter-bar">
                <div class="search-wrap">
                    <i class="bi bi-search"></i>
                    <input type="text" name="keyword" class="filter-input"
                           placeholder="Tìm email..."
                           value="${keyword}">
                </div>
                <select name="role" class="filter-input" style="cursor:pointer;min-width:140px;">
                    <option value="">Tất cả vai trò</option>
                    <option value="customer" ${roleFilter == 'customer' ? 'selected' : ''}>Khách hàng</option>
                    <option value="admin"    ${roleFilter == 'admin'    ? 'selected' : ''}>Quản trị viên</option>
                </select>
                <select name="status" class="filter-input" style="cursor:pointer;min-width:140px;">
                    <option value="">Tất cả trạng thái</option>
                    <option value="active" ${statusFilter == 'active' ? 'selected' : ''}>Hoạt động</option>
                    <option value="locked" ${statusFilter == 'locked' ? 'selected' : ''}>Đã khóa</option>
                </select>
                <button type="submit" class="btn btn-primary btn-sm" style="border-radius:8px;font-size:13px;padding:7px 16px;">
                    <i class="bi bi-search me-1"></i>Tìm
                </button>
            </form>
            <div class="card-box">
                <div style="overflow-x:auto;">
                    <table class="admin-table">
                        <thead><tr><th>#</th><th>Avatar</th><th>Họ và tên</th><th>Email</th><th>Vai trò</th><th>Trạng thái</th><th>Ngày tạo</th><th>Hành động</th></tr></thead>
                        <tbody>
                            <c:forEach var="u" items="${users}">
                            <tr>
                                <td>${u.id}</td>
                                <td>
                                    <div class="user-avatar" style="background:var(--primary);">
                                        <c:out value="${u.fullname.substring(0, 1).toUpperCase()}"/>
                                    </div>
                                </td>
                                <td><strong><c:out value="${u.fullname}"/></strong></td>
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

                                <td style="white-space:nowrap;">
                                    <button type="button" class="btn-icon edit" title="Chỉnh sửa"
                                            onclick="openEditModal(${u.id}, '${fn:escapeXml(u.fullname)}', '${fn:escapeXml(u.email)}', ${u.admin})">
                                        <i class="bi bi-pencil"></i>
                                    </button>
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
                <c:set var="filterQs" value="&keyword=${keyword}&role=${roleFilter}&status=${statusFilter}"/>
                <div class="admin-paging">
                    <a href="?page=1${filterQs}" class="page-btn-sm ${currentPage == 1 ? 'disabled' : ''}">|&lt;</a>
                    <a href="?page=${currentPage > 1 ? currentPage - 1 : 1}${filterQs}" class="page-btn-sm ${currentPage == 1 ? 'disabled' : ''}">&lt;</a>
                    <c:forEach begin="1" end="${totalPages}" var="p">
                        <c:if test="${p >= currentPage - 2 && p <= currentPage + 2}">
                            <a href="?page=${p}${filterQs}" class="page-btn-sm ${p == currentPage ? 'active' : ''}">${p}</a>
                        </c:if>
                    </c:forEach>
                    <a href="?page=${currentPage < totalPages ? currentPage + 1 : totalPages}${filterQs}" class="page-btn-sm ${currentPage == totalPages ? 'disabled' : ''}">&gt;</a>
                    <a href="?page=${totalPages}${filterQs}" class="page-btn-sm ${currentPage == totalPages ? 'disabled' : ''}">&gt;|</a>
                    <span style="font-size:12px;color:var(--text-muted);margin-left:8px;">Trang ${currentPage}/${totalPages}</span>
                </div>
                </c:if>
            </div>
        </div>
    </div>
</div>
<!-- Modal chỉnh sửa người dùng -->
<div class="modal fade" id="editUserModal" tabindex="-1" aria-labelledby="editUserModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="border-radius:16px;border:none;">
            <div class="modal-header" style="border-bottom:1px solid var(--border);padding:16px 20px;">
                <h5 class="modal-title" id="editUserModalLabel" style="font-size:16px;font-weight:700;">
                    <i class="bi bi-pencil-square me-2 text-primary"></i>Chỉnh sửa người dùng
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST" action="${pageContext.request.contextPath}/admin/users">
                <div class="modal-body" style="padding:20px;">
                    <input type="hidden" name="action" value="edit">
                    <input type="hidden" name="id" id="editUserId">
                    <div class="mb-3">
                        <label class="form-label" style="font-size:13px;font-weight:600;">Họ và tên <span class="text-danger">*</span></label>
                        <input type="text" name="fullname" id="editUserFullname" class="form-control" required
                               style="border-radius:10px;font-size:14px;">
                    </div>
                    <div class="mb-3">
                        <label class="form-label" style="font-size:13px;font-weight:600;">Email <span class="text-danger">*</span></label>
                        <input type="email" name="email" id="editUserEmail" class="form-control" required
                               style="border-radius:10px;font-size:14px;">
                    </div>
                    <div class="mb-3">
                        <label class="form-label" style="font-size:13px;font-weight:600;">Vai trò</label>
                        <select name="isAdmin" id="editUserRole" class="form-select" style="border-radius:10px;font-size:14px;">
                            <option value="false">Khách hàng</option>
                            <option value="true">Quản trị viên</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer" style="padding:12px 20px;border-top:1px solid var(--border);">
                    <button type="button" class="btn btn-outline-secondary btn-sm" data-bs-dismiss="modal"
                            style="border-radius:8px;font-size:13px;">Hủy</button>
                    <button type="submit" class="btn btn-primary btn-sm"
                            style="border-radius:8px;font-size:13px;">
                        <i class="bi bi-check-lg me-1"></i>Lưu thay đổi
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
function openEditModal(id, fullname, email, isAdmin) {
    document.getElementById('editUserId').value      = id;
    document.getElementById('editUserFullname').value = fullname;
    document.getElementById('editUserEmail').value    = email;
    document.getElementById('editUserRole').value     = String(isAdmin);
    new bootstrap.Modal(document.getElementById('editUserModal')).show();
}
</script>
</body>
</html>
