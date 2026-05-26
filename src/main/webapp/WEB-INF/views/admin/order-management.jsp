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
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-sidebar.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/order-management.css">
</head>
<body>
<div class="admin-layout">
    <jsp:include page="/WEB-INF/views/admin/layout/admin-sidebar.jsp"/>
    <div class="admin-main">
        <div class="admin-topbar">
            <div class="topbar-title"><i class="bi bi-receipt me-2 text-primary"></i>Quản lý đơn hàng</div>
        </div>
        <div class="admin-content">
            <!-- Filter -->
            <div class="filter-bar">
                <div class="search-wrap">
                    <i class="bi bi-search"></i>
                    <input type="text" class="filter-input" placeholder="Tìm mã đơn, tên khách...">
                </div>
                <select class="filter-select">
                    <option>Tất cả trạng thái</option>
                    <option>Chờ xác nhận</option>
                    <option>Đã xác nhận</option>
                    <option>Đang giao</option>
                    <option>Đã giao</option>
                    <option>Đã hủy</option>
                </select>
                <input type="date" class="filter-input" title="Từ ngày">
                <input type="date" class="filter-input" title="Đến ngày">
            </div>

            <!-- Table -->
            <div class="card-box">
                <div style="overflow-x:auto;">
                    <table class="admin-table">
                        <thead><tr><th>Mã đơn</th><th>Khách hàng</th><th>Ngày đặt</th><th>Tổng tiền</th><th>Trạng thái</th><th>Hành động</th></tr></thead>
                        <tbody>
                            <tr>
                                <td><strong>#SS-2025052501</strong></td><td>Nguyễn Văn An</td><td>25/05/2025</td>
                                <td style="font-weight:700;color:var(--primary);">29.070.000₫</td>
                                <td><span class="status-badge badge-pending"><i class="bi bi-clock"></i>Chờ xác nhận</span></td>
                                <td>
                                    <button class="btn-icon view" title="Xem"><i class="bi bi-eye"></i></button>
                                    <button class="btn-icon confirm" title="Xác nhận"><i class="bi bi-check-circle"></i></button>
                                    <button class="btn-icon cancel" title="Hủy"><i class="bi bi-x-circle"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td><strong>#SS-2025051802</strong></td><td>Trần Thị Bích</td><td>18/05/2025</td>
                                <td style="font-weight:700;color:var(--primary);">2.580.000₫</td>
                                <td><span class="status-badge badge-confirmed"><i class="bi bi-check-circle"></i>Đã xác nhận</span></td>
                                <td>
                                    <button class="btn-icon view" title="Xem"><i class="bi bi-eye"></i></button>
                                    <button class="btn-icon cancel" title="Hủy"><i class="bi bi-x-circle"></i></button>
                                </td>
                            </tr>
                            <tr>
                                <td><strong>#SS-2025051003</strong></td><td>Lê Minh Khoa</td><td>10/05/2025</td>
                                <td style="font-weight:700;color:var(--primary);">18.500.000₫</td>
                                <td><span class="status-badge badge-shipping"><i class="bi bi-truck"></i>Đang giao</span></td>
                                <td><button class="btn-icon view" title="Xem"><i class="bi bi-eye"></i></button></td>
                            </tr>
                            <tr>
                                <td><strong>#SS-2025042804</strong></td><td>Phạm Thị Lan</td><td>28/04/2025</td>
                                <td style="font-weight:700;color:var(--primary);">3.750.000₫</td>
                                <td><span class="status-badge badge-delivered"><i class="bi bi-bag-check"></i>Đã giao</span></td>
                                <td><button class="btn-icon view" title="Xem"><i class="bi bi-eye"></i></button></td>
                            </tr>
                            <tr>
                                <td><strong>#SS-2025041505</strong></td><td>Hoàng Văn Bình</td><td>15/04/2025</td>
                                <td style="font-weight:700;color:var(--text-muted);">690.000₫</td>
                                <td><span class="status-badge badge-cancelled"><i class="bi bi-x-circle"></i>Đã hủy</span></td>
                                <td><button class="btn-icon view" title="Xem"><i class="bi bi-eye"></i></button></td>
                            </tr>
                            <c:forEach begin="6" end="10" var="i">
                            <tr>
                                <td><strong>#SS-20250${i}0${i}06</strong></td><td>Khách hàng ${i}</td><td>0${i}/05/2025</td>
                                <td style="font-weight:700;color:var(--primary);">${i * 1500000}₫</td>
                                <td><span class="status-badge badge-delivered"><i class="bi bi-bag-check"></i>Đã giao</span></td>
                                <td><button class="btn-icon view" title="Xem"><i class="bi bi-eye"></i></button></td>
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
                    <span style="font-size:12px;color:var(--text-muted);margin-left:8px;">Tổng 1.284 đơn hàng</span>
                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
