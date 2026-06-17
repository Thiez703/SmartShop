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
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-sidebar.css?v=2">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-global.css?v=2">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/product-management.css?v=2">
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
        <c:set var="topbarTitle" value="Quản lý danh mục" scope="request"/>
        <c:set var="topbarIcon"  value="bi bi-tags" scope="request"/>
        <c:set var="topbarExtra" scope="request">
            <button class="btn-add" data-bs-toggle="modal" data-bs-target="#addModal">
                <i class="bi bi-plus-lg me-1"></i>Thêm danh mục
            </button>
        </c:set>
        <jsp:include page="/WEB-INF/views/admin/layout/admin-topbar.jsp"/>

        <div class="admin-content">
            <!-- Gọi file hiển thị các thông báo thành công hoặc lỗi khi quản lý danh mục -->
            <jsp:include page="_category_alerts.jsp"/>
            
            <!-- Gọi file hiển thị bảng danh sách tất cả danh mục hiện có -->
            <jsp:include page="_category_table.jsp"/>
        </div>
    </div>
</div>

<!-- Gọi file chứa mã nguồn của các Modal Thêm mới và Chỉnh sửa danh mục -->
<jsp:include page="_category_modals.jsp"/>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/admin/category-management.js"></script>
</body>
</html>

