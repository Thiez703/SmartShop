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
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-sidebar.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/dashboard.css">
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
        <div class="admin-topbar">
            <div class="topbar-title"><i class="bi bi-speedometer2 me-2 text-primary"></i>Dashboard</div>
            <div class="topbar-actions">
                <span class="topbar-date"><i class="bi bi-calendar3 me-1"></i>25/05/2025</span>
                <button class="btn-notif" title="Thông báo">
                    <i class="bi bi-bell"></i>
                    <span class="notif-badge">3</span>
                </button>
            </div>
        </div>

        <!-- Content -->
        <div class="admin-content">

            <!-- Stat cards -->
            <div class="row g-3 mb-4">
                <div class="col-6 col-xl-3">
                    <div class="stat-card">
                        <div class="stat-icon-wrap stat-icon-orange"><i class="bi bi-bag-check-fill"></i></div>
                        <div>
                            <div class="stat-number">1.284</div>
                            <div class="stat-label">Tổng đơn hàng</div>
                            <div class="stat-growth growth-up"><i class="bi bi-arrow-up-right"></i>+12%</div>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-xl-3">
                    <div class="stat-card">
                        <div class="stat-icon-wrap stat-icon-blue"><i class="bi bi-currency-dollar"></i></div>
                        <div>
                            <div class="stat-number" style="font-size:20px;">284.5M₫</div>
                            <div class="stat-label">Doanh thu tháng</div>
                            <div class="stat-growth growth-up"><i class="bi bi-arrow-up-right"></i>+8.3%</div>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-xl-3">
                    <div class="stat-card">
                        <div class="stat-icon-wrap stat-icon-green"><i class="bi bi-people-fill"></i></div>
                        <div>
                            <div class="stat-number">3.127</div>
                            <div class="stat-label">Khách hàng</div>
                            <div class="stat-growth growth-up"><i class="bi bi-arrow-up-right"></i>+24</div>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-xl-3">
                    <div class="stat-card">
                        <div class="stat-icon-wrap stat-icon-purple"><i class="bi bi-box-seam-fill"></i></div>
                        <div>
                            <div class="stat-number">892</div>
                            <div class="stat-label">Sản phẩm</div>
                            <div class="stat-growth growth-down"><i class="bi bi-arrow-down-right"></i>-5</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Row 2 -->
            <div class="row g-3">
                <!-- Orders table (col 8) -->
                <div class="col-xl-8">
                    <div class="card-box">
                        <div class="card-box-head">
                            <div class="section-heading mb-0"><i class="bi bi-receipt text-primary"></i>Đơn hàng mới nhất</div>
                            <a href="${pageContext.request.contextPath}/admin/orders" class="btn-view-all">Xem tất cả <i class="bi bi-arrow-right"></i></a>
                        </div>
                        <div style="overflow-x:auto;">
                            <table class="admin-table">
                                <thead><tr><th>Mã đơn</th><th>Khách hàng</th><th>Tổng tiền</th><th>Trạng thái</th><th>Hành động</th></tr></thead>
                                <tbody>
                                    <tr><td><strong>#SS-001</strong></td><td>Nguyễn Văn An</td><td class="fw-600" style="color:var(--primary);">29.070.000₫</td><td><span class="status-badge badge-pending"><i class="bi bi-clock"></i>Chờ xác nhận</span></td><td><button class="btn-icon text-secondary" title="Xem"><i class="bi bi-eye"></i></button></td></tr>
                                    <tr><td><strong>#SS-002</strong></td><td>Trần Thị Bích</td><td class="fw-600" style="color:var(--primary);">2.580.000₫</td><td><span class="status-badge badge-confirmed"><i class="bi bi-check-circle"></i>Đã xác nhận</span></td><td><button class="btn-icon text-secondary" title="Xem"><i class="bi bi-eye"></i></button></td></tr>
                                    <tr><td><strong>#SS-003</strong></td><td>Lê Minh Khoa</td><td class="fw-600" style="color:var(--primary);">18.500.000₫</td><td><span class="status-badge badge-shipping"><i class="bi bi-truck"></i>Đang giao</span></td><td><button class="btn-icon text-secondary" title="Xem"><i class="bi bi-eye"></i></button></td></tr>
                                    <tr><td><strong>#SS-004</strong></td><td>Phạm Thị Lan</td><td class="fw-600" style="color:var(--primary);">3.750.000₫</td><td><span class="status-badge badge-delivered"><i class="bi bi-bag-check"></i>Đã giao</span></td><td><button class="btn-icon text-secondary" title="Xem"><i class="bi bi-eye"></i></button></td></tr>
                                    <tr><td><strong>#SS-005</strong></td><td>Hoàng Văn Bình</td><td class="fw-600" style="color:var(--text-muted);">690.000₫</td><td><span class="status-badge badge-cancelled"><i class="bi bi-x-circle"></i>Đã hủy</span></td><td><button class="btn-icon text-secondary" title="Xem"><i class="bi bi-eye"></i></button></td></tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- Top products (col 4) -->
                <div class="col-xl-4">
                    <div class="card-box" style="height:100%;">
                        <div class="card-box-head">
                            <div class="section-heading mb-0"><i class="bi bi-trophy text-primary"></i>Top bán chạy</div>
                            <a href="${pageContext.request.contextPath}/admin/reports" class="btn-view-all">Chi tiết</a>
                        </div>
                        <div style="padding:16px 20px;">
                            <div class="top-prod-item">
                                <div class="top-prod-img"><img src="https://placehold.co/40x40/F5F7FA/F37021?text=1" alt="1"></div>
                                <div style="flex:1;min-width:0;">
                                    <div class="top-prod-name">Điện thoại XYZ Pro Max</div>
                                    <div class="top-prod-sold">312 đã bán</div>
                                    <div class="top-prod-bar"><div class="top-prod-fill" style="width:100%;"></div></div>
                                </div>
                            </div>
                            <div class="top-prod-item">
                                <div class="top-prod-img"><img src="https://placehold.co/40x40/E3F2FD/0066B3?text=2" alt="2"></div>
                                <div style="flex:1;min-width:0;">
                                    <div class="top-prod-name">Laptop ABC UltraBook i7</div>
                                    <div class="top-prod-sold">248 đã bán</div>
                                    <div class="top-prod-bar"><div class="top-prod-fill" style="width:80%;"></div></div>
                                </div>
                            </div>
                            <div class="top-prod-item">
                                <div class="top-prod-img"><img src="https://placehold.co/40x40/E8F5E9/2E7D32?text=3" alt="3"></div>
                                <div style="flex:1;min-width:0;">
                                    <div class="top-prod-name">Tai nghe DEF Pro ANC</div>
                                    <div class="top-prod-sold">201 đã bán</div>
                                    <div class="top-prod-bar"><div class="top-prod-fill" style="width:64%;"></div></div>
                                </div>
                            </div>
                            <div class="top-prod-item">
                                <div class="top-prod-img"><img src="https://placehold.co/40x40/FFF3E0/F37021?text=4" alt="4"></div>
                                <div style="flex:1;min-width:0;">
                                    <div class="top-prod-name">Bàn phím cơ GHI Pro</div>
                                    <div class="top-prod-sold">178 đã bán</div>
                                    <div class="top-prod-bar"><div class="top-prod-fill" style="width:57%;"></div></div>
                                </div>
                            </div>
                            <div class="top-prod-item">
                                <div class="top-prod-img"><img src="https://placehold.co/40x40/F3E5F5/6A1B9A?text=5" alt="5"></div>
                                <div style="flex:1;min-width:0;">
                                    <div class="top-prod-name">Chuột JKL Ergonomic</div>
                                    <div class="top-prod-sold">145 đã bán</div>
                                    <div class="top-prod-bar"><div class="top-prod-fill" style="width:46%;"></div></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

        </div><!-- /admin-content -->
    </div><!-- /admin-main -->
</div><!-- /admin-layout -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
