<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="activePage" value="reports" scope="request"/>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Báo cáo — SmartShop Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-sidebar.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/report.css">
</head>
<body>
<div class="admin-layout">
    <jsp:include page="/WEB-INF/views/admin/layout/admin-sidebar.jsp"/>
    <div class="admin-main">
        <c:set var="topbarTitle" value="Báo cáo & Thống kê" scope="request"/>
        <c:set var="topbarIcon"  value="bi bi-bar-chart" scope="request"/>
        <jsp:include page="/WEB-INF/views/admin/layout/admin-topbar.jsp"/>

        <div class="admin-content">
            <!-- Gọi file chứa các Tab điều hướng giữa các loại báo cáo -->
            <jsp:include page="_report_tabs.jsp"/>
            
            <!-- Gọi file nội dung Tab Báo cáo Doanh thu (số liệu, bảng doanh thu tháng) -->
            <jsp:include page="_report_revenue.jsp"/>
            
            <!-- Gọi file nội dung Tab Báo cáo Sản phẩm (top bán chạy) -->
            <jsp:include page="_report_products.jsp"/>
            
            <!-- Gọi file nội dung Tab Báo cáo Khách hàng (số lượng, khách mới) -->
            <jsp:include page="_report_customers.jsp"/>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
