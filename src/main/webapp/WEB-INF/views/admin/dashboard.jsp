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
                <span class="topbar-date"><i class="bi bi-calendar3 me-1"></i>
                    <jsp:useBean id="now" class="java.util.Date" />
                    <fmt:formatDate value="${now}" pattern="dd/MM/yyyy" />
                </span>
                <a href="${pageContext.request.contextPath}/admin/orders?status=PENDING" class="btn-notif" title="Đơn chờ xác nhận">
                    <i class="bi bi-bell"></i>
                </a>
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
                            <div class="stat-number"><fmt:formatNumber value="${totalOrders}" pattern="#,###"/></div>
                            <div class="stat-label">Tổng đơn hàng</div>
                            <div class="stat-growth growth-up"><i class="bi bi-arrow-up-right"></i>+12%</div>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-xl-3">
                    <div class="stat-card">
                        <div class="stat-icon-wrap stat-icon-blue"><i class="bi bi-currency-dollar"></i></div>
                        <div>
                            <div class="stat-number" style="font-size:20px;"><fmt:formatNumber value="${monthlyRevenue}" pattern="#,###"/>₫</div>
                            <div class="stat-label">Doanh thu tháng</div>
                            <div class="stat-growth growth-up"><i class="bi bi-arrow-up-right"></i>+8.3%</div>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-xl-3">
                    <div class="stat-card">
                        <div class="stat-icon-wrap stat-icon-green"><i class="bi bi-people-fill"></i></div>
                        <div>
                            <div class="stat-number"><fmt:formatNumber value="${totalCustomers}" pattern="#,###"/></div>
                            <div class="stat-label">Khách hàng</div>
                            <div class="stat-growth growth-up"><i class="bi bi-arrow-up-right"></i>+24</div>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-xl-3">
                    <div class="stat-card">
                        <div class="stat-icon-wrap stat-icon-purple"><i class="bi bi-box-seam-fill"></i></div>
                        <div>
                            <div class="stat-number"><fmt:formatNumber value="${totalProducts}" pattern="#,###"/></div>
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
                                    <c:forEach var="o" items="${latestOrders}">
                                    <tr>
                                        <td><strong>#SS-${o.id}</strong></td>
                                        <td><c:out value="${o.user.fullname}"/></td>
                                        <td class="fw-600" style="color:var(--primary);">
                                            <fmt:formatNumber value="${o.totalPrice}" pattern="#,###"/>₫
                                        </td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${o.status == 'PENDING'}"><span class="status-badge badge-pending"><i class="bi bi-clock"></i>Chờ xác nhận</span></c:when>
                                                <c:when test="${o.status == 'CONFIRMED'}"><span class="status-badge badge-confirmed"><i class="bi bi-check-circle"></i>Đã xác nhận</span></c:when>
                                                <c:when test="${o.status == 'SHIPPING'}"><span class="status-badge badge-shipping"><i class="bi bi-truck"></i>Đang giao</span></c:when>
                                                <c:when test="${o.status == 'DELIVERED'}"><span class="status-badge badge-delivered"><i class="bi bi-bag-check"></i>Đã giao</span></c:when>
                                                <c:when test="${o.status == 'CANCELLED'}"><span class="status-badge badge-cancelled"><i class="bi bi-x-circle"></i>Đã hủy</span></c:when>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/admin/orders?action=view&id=${o.id}" class="btn-icon text-secondary" title="Xem">
                                                <i class="bi bi-eye"></i>
                                            </a>
                                        </td>
                                    </tr>
                                    </c:forEach>
                                    <c:if test="${empty latestOrders}">
                                        <tr><td colspan="5" class="text-center py-4 text-muted">Không có đơn hàng nào mới.</td></tr>
                                    </c:if>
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
                            <c:forEach var="p" items="${topProducts}" varStatus="loop">
                            <div class="top-prod-item">
                                <div class="top-prod-img">
                                    <img src="${pageContext.request.contextPath}${not empty p.images ? p.images[0].imageUrl : '/assets/images/no-image.svg'}" 
                                         alt="${p.name}">
                                </div>
                                <div style="flex:1;min-width:0;">
                                    <div class="top-prod-name"><c:out value="${p.name}"/></div>
                                    <div class="top-prod-sold">Bán chạy #${loop.index + 1}</div>
                                    <div class="top-prod-bar"><div class="top-prod-fill" style="width:${100 - loop.index * 15}%;"></div></div>
                                </div>
                            </div>
                            </c:forEach>
                            <c:if test="${empty topProducts}">
                                <div class="text-center py-4 text-muted">Chưa có dữ liệu bán hàng.</div>
                            </c:if>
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
