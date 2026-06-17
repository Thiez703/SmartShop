<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="activePage" value="orders" scope="request"/>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Quản lý đơn hàng — SmartShop Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-sidebar.css?v=2">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-global.css?v=2">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/order-management.css?v=2">
</head>
<body>
<div class="admin-layout">
    <jsp:include page="/WEB-INF/views/admin/layout/admin-sidebar.jsp"/>
    <div class="admin-main">
        <c:set var="topbarTitle" value="Quản lý đơn hàng" scope="request"/>
        <c:set var="topbarIcon"  value="bi bi-receipt" scope="request"/>
        <jsp:include page="/WEB-INF/views/admin/layout/admin-topbar.jsp"/>
        
        <div class="admin-content">
            <!-- Gọi file chứa thanh tìm kiếm và bộ lọc trạng thái đơn hàng -->
            <jsp:include page="_order_filters.jsp"/>
            
            <!-- Gọi file hiển thị bảng danh sách đơn hàng và bộ nút phân trang -->
            <jsp:include page="_order_table.jsp"/>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

