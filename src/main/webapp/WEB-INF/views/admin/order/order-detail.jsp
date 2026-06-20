<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="activePage" value="orders" scope="request"/>
<c:set var="ctx" value="${pageContext.request.contextPath}" scope="request"/>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Chi tiết đơn hàng #SS-${order.id} — SmartShop Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${ctx}/assets/css/style.css">
<link rel="stylesheet" href="${ctx}/assets/css/admin/admin-sidebar.css?v=2">
<link rel="stylesheet" href="${ctx}/assets/css/admin/admin-global.css?v=2">
<link rel="stylesheet" href="${ctx}/assets/css/admin/order-management.css?v=2">
<link rel="stylesheet" href="${ctx}/assets/css/admin/order-detail-view.css?v=2">
</head>
<body>
<div class="admin-layout">
    <jsp:include page="/WEB-INF/views/admin/layout/admin-sidebar.jsp"/>
    <div class="admin-main">
        <!-- Gọi file chứa thanh tiêu đề và các thông báo trạng thái cập nhật -->
        <jsp:include page="_order_detail_header.jsp"/>

        <div class="admin-content">
            <!-- Gọi file hiển thị thanh tiến trình đơn hàng và lý do hủy nếu có -->
            <jsp:include page="/WEB-INF/views/customer/order/_order_detail_stepper.jsp"/>
            
            <div class="row g-4">
                <!-- Left col -->
                <div class="col-lg-8">
                    <!-- Gọi file hiển thị bảng chi tiết các sản phẩm khách đã đặt -->
                    <jsp:include page="_order_detail_products.jsp"/>
                    
                    <!-- Gọi file hiển thị thông tin người nhận và địa chỉ giao hàng -->
                    <jsp:include page="_order_detail_info.jsp"/>
                </div>

                <!-- Right col -->
                <div class="col-lg-4">
                    <!-- Gọi file chứa tóm tắt đơn hàng và form cập nhật trạng thái đơn -->
                    <jsp:include page="_order_detail_sidebar.jsp"/>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

