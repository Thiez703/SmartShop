<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="activePage" value="categories" scope="request"/>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Sửa danh mục — SmartShop Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-sidebar.css?v=2">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-global.css?v=2">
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
        <c:set var="topbarTitle" value="Sửa danh mục" scope="request"/>
        <c:set var="topbarIcon"  value="bi bi-pencil-square" scope="request"/>
        <c:set var="topbarExtra" scope="request">
            <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-outline-secondary" style="border-radius:9px; padding:8px 16px;">
                <i class="bi bi-arrow-left me-1"></i>Quay lại
            </a>
        </c:set>
        <jsp:include page="/WEB-INF/views/admin/layout/admin-topbar.jsp"/>

        <div class="admin-content">
            <div class="card" style="border: none; box-shadow: 0 4px 12px rgba(0,0,0,0.04); border-radius: var(--radius-md); max-width: 600px; margin: 0 auto;">
                <div class="card-body p-4">
                    <form method="post" action="${pageContext.request.contextPath}/admin/categories" accept-charset="UTF-8">
                        <input type="hidden" name="action" value="edit">
                        <input type="hidden" name="id" value="${category.id}">
                        
                        <div class="mb-4">
                            <label class="form-label fw-semibold" style="color: var(--text-main);">Tên danh mục <span class="text-danger">*</span></label>
                            <input type="text" name="name" class="form-control form-control-lg"
                                   value="${category.name}" required maxlength="100" style="font-size: 15px;">
                        </div>
                        <div class="mb-4">
                            <label class="form-label fw-semibold" style="color: var(--text-main);">Mô tả</label>
                            <textarea name="description" class="form-control" rows="4" style="font-size: 15px;">${category.description}</textarea>
                        </div>
                        
                        <div class="d-flex justify-content-end gap-2 mt-4 pt-3" style="border-top: 1px solid rgba(0,0,0,0.06);">
                            <a href="${pageContext.request.contextPath}/admin/categories" class="btn btn-outline-secondary" style="border-radius:9px; padding:10px 24px;">Hủy</a>
                            <button type="submit" class="btn btn-primary" style="border-radius:9px; padding:10px 24px; font-weight: 500;">
                                <i class="bi bi-check-lg me-1"></i>Cập nhật
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
