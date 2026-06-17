<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<div class="card-box">
    <div class="table-responsive">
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