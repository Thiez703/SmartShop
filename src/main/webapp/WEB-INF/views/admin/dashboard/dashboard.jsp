<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="activePage" value="dashboard" scope="request"/>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Dashboard — SmartShop Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-sidebar.css?v=2">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-global.css?v=2">
</head>
<body>
<div class="admin-layout">
    <!-- Sidebar -->
    <button class="admin-sidebar-toggle" onclick="document.getElementById('adminSidebar').classList.toggle('open')" aria-label="Menu">
        <i class="bi bi-list"></i>
    </button>
    <jsp:include page="/WEB-INF/views/admin/layout/admin-sidebar.jsp"/>

    <!-- Main -->
    <div class="admin-main">
        <!-- Topbar -->
        <c:set var="topbarTitle" value="Dashboard" scope="request"/>
        <c:set var="topbarIcon"  value="bi bi-speedometer2" scope="request"/>
        <jsp:include page="/WEB-INF/views/admin/layout/admin-topbar.jsp"/>

        <!-- Content -->
        <div class="admin-content">

            <!-- Gọi file chứa các thẻ thống kê tổng quan (Đơn hàng, Doanh thu, Khách hàng, Sản phẩm) -->
            <jsp:include page="_stat_cards.jsp"/>

            <!-- Row 2 -->
            <div class="row g-3">
                <!-- Orders table (col 8) -->
                <div class="col-xl-8">
                    <!-- Gọi file hiển thị danh sách các đơn hàng mới nhất -->
                    <jsp:include page="_latest_orders.jsp"/>
                </div>

                <!-- Top products (col 4) -->
                <div class="col-xl-4">
                    <!-- Gọi file hiển thị danh sách các sản phẩm bán chạy nhất -->
                    <jsp:include page="_top_products.jsp"/>
                </div>
            </div>

        </div><!-- /admin-content -->
    </div><!-- /admin-main -->
</div><!-- /admin-layout -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

