<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="activePage" value="categories" scope="request"/>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Quản lý danh mục — SmartShop Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-sidebar.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/product-management.css">
</head>
<body>
<div class="admin-layout">
    <button class="admin-sidebar-toggle"
            onclick="document.getElementById('adminSidebar').classList.toggle('open')"
            aria-label="Menu">
        <i class="bi bi-list"></i>
    </button>
    <jsp:include page="/WEB-INF/views/admin/layout/admin-sidebar.jsp"/>

    <div class="admin-main">
        <div class="admin-topbar">
            <div class="topbar-title">
                <i class="bi bi-tags me-2 text-primary"></i>Quản lý danh mục
            </div>
            <button class="btn-add" data-bs-toggle="modal" data-bs-target="#addModal">
                <i class="bi bi-plus-lg me-1"></i>Thêm danh mục
            </button>
        </div>

        <div class="admin-content">

            <%-- ── Alerts ── --%>
            <c:if test="${not empty param.success}">
            <div class="alert alert-success alert-dismissible fade show mb-3" role="alert">
                <i class="bi bi-check-circle-fill me-2"></i>
                <c:choose>
                    <c:when test="${param.success eq 'add'}">Thêm danh mục thành công!</c:when>
                    <c:when test="${param.success eq 'edit'}">Cập nhật danh mục thành công!</c:when>
                    <c:when test="${param.success eq 'delete'}">Xóa danh mục thành công!</c:when>
                    <c:otherwise>Thao tác thành công!</c:otherwise>
                </c:choose>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            </c:if>
            <c:if test="${not empty param.error}">
            <div class="alert alert-danger alert-dismissible fade show mb-3" role="alert">
                <i class="bi bi-exclamation-circle-fill me-2"></i>
                <c:choose>
                    <c:when test="${param.error eq 'has_products'}">Không thể xóa: danh mục này còn sản phẩm!</c:when>
                    <c:when test="${param.error eq 'not_found'}">Danh mục không tồn tại.</c:when>
                    <c:when test="${param.error eq 'empty_name'}">Tên danh mục không được để trống.</c:when>
                    <c:otherwise>Đã xảy ra lỗi. Vui lòng thử lại.</c:otherwise>
                </c:choose>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            </c:if>

            <%-- ── Table ── --%>
            <div class="card-box">
                <div style="overflow-x:auto;">
                    <table class="admin-table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Tên danh mục</th>
                                <th>Mô tả</th>
                                <th style="text-align:center;">Hành động</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="cat" items="${categories}" varStatus="st">
                            <tr>
                                <td style="color:var(--text-muted);">${st.count}</td>
                                <td><strong><c:out value="${cat.name}"/></strong></td>
                                <td style="color:var(--text-muted);max-width:420px;">
                                    <c:out value="${cat.description}"/>
                                </td>
                                <td style="text-align:center;white-space:nowrap;">
                                    <button class="btn-icon-edit"
                                            data-bs-toggle="modal"
                                            data-bs-target="#editModal"
                                            data-id="${cat.id}"
                                            data-name="${cat.name}"
                                            onclick="fillEdit(this, ${cat.id})"
                                            title="Sửa">
                                        <i class="bi bi-pencil-square"></i>
                                    </button>
                                    <form method="post"
                                          action="${pageContext.request.contextPath}/admin/categories"
                                          accept-charset="UTF-8"
                                          style="display:inline;"
                                          onsubmit="return confirm('Xóa danh mục «${cat.name}»?')">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="id" value="${cat.id}">
                                        <button type="submit" class="btn-icon-del" title="Xóa">
                                            <i class="bi bi-trash3"></i>
                                        </button>
                                    </form>
                                    <%-- Hidden desc for JS read --%>
                                    <span class="d-none" id="cat-desc-${cat.id}"><c:out value="${cat.description}"/></span>
                                </td>
                            </tr>
                            </c:forEach>
                            <c:if test="${empty categories}">
                            <tr>
                                <td colspan="4" class="text-center py-5" style="color:var(--text-muted);">
                                    <i class="bi bi-inbox" style="font-size:36px;"></i>
                                    <div class="mt-2">Chưa có danh mục nào.</div>
                                </td>
                            </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </div>
</div>

<%-- ── ADD MODAL ── --%>
<div class="modal fade" id="addModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form method="post"
                  action="${pageContext.request.contextPath}/admin/categories"
                  accept-charset="UTF-8">
                <input type="hidden" name="action" value="add">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">
                        <i class="bi bi-plus-circle me-2 text-primary"></i>Thêm danh mục mới
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label-md">Tên danh mục <span class="text-danger">*</span></label>
                        <input type="text" name="name" class="form-ctrl"
                               placeholder="Nhập tên danh mục" required maxlength="100">
                    </div>
                    <div class="mb-1">
                        <label class="form-label-md">Mô tả</label>
                        <textarea name="description" class="form-ctrl" rows="3"
                                  placeholder="Nhập mô tả (tuỳ chọn)"></textarea>
                    </div>
                </div>
                <div class="modal-footer gap-2">
                    <button type="button" class="btn btn-outline-secondary"
                            style="border-radius:9px;" data-bs-dismiss="modal">Hủy</button>
                    <button type="submit" class="btn-add" style="padding:9px 22px;">
                        <i class="bi bi-check-lg me-1"></i>Lưu
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<%-- ── EDIT MODAL ── --%>
<div class="modal fade" id="editModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form method="post"
                  action="${pageContext.request.contextPath}/admin/categories"
                  accept-charset="UTF-8">
                <input type="hidden" name="action" value="edit">
                <input type="hidden" name="id" id="editId">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">
                        <i class="bi bi-pencil-square me-2 text-primary"></i>Sửa danh mục
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label-md">Tên danh mục <span class="text-danger">*</span></label>
                        <input type="text" name="name" id="editName" class="form-ctrl"
                               required maxlength="100">
                    </div>
                    <div class="mb-1">
                        <label class="form-label-md">Mô tả</label>
                        <textarea name="description" id="editDesc" class="form-ctrl" rows="3"></textarea>
                    </div>
                </div>
                <div class="modal-footer gap-2">
                    <button type="button" class="btn btn-outline-secondary"
                            style="border-radius:9px;" data-bs-dismiss="modal">Hủy</button>
                    <button type="submit" class="btn-add" style="padding:9px 22px;">
                        <i class="bi bi-check-lg me-1"></i>Cập nhật
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
function fillEdit(btn, catId) {
    document.getElementById('editId').value   = btn.dataset.id;
    document.getElementById('editName').value = btn.dataset.name;
    var descEl = document.getElementById('cat-desc-' + catId);
    document.getElementById('editDesc').value = descEl ? descEl.textContent.trim() : '';
}
</script>
</body>
</html>
