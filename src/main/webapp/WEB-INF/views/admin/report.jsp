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
        <div class="admin-topbar">
            <div class="topbar-title"><i class="bi bi-bar-chart me-2 text-primary"></i>Báo cáo &amp; Thống kê</div>
        </div>
        <div class="admin-content">

            <!-- Tabs -->
            <div class="report-tabs">
                <a href="?tab=revenue" class="report-tab ${'revenue' eq tab ? 'active' : ''}">
                    <i class="bi bi-graph-up me-1"></i>Doanh thu
                </a>
                <a href="?tab=products" class="report-tab ${'products' eq tab ? 'active' : ''}">
                    <i class="bi bi-trophy me-1"></i>Sản phẩm bán chạy
                </a>
                <a href="?tab=customers" class="report-tab ${'customers' eq tab ? 'active' : ''}">
                    <i class="bi bi-people me-1"></i>Khách hàng
                </a>
            </div>

            <!-- Tab: Doanh thu -->
            <div class="tab-content-custom ${'revenue' eq tab ? 'show' : ''}" id="tab-revenue">
                <div class="filter-bar mb-3">
                    <select class="filter-select">
                        <option>Năm 2025</option>
                        <option>Năm 2024</option>
                    </select>
                    <select class="filter-select">
                        <option>Tất cả tháng</option>
                        <c:forEach begin="1" end="12" var="m">
                            <option>Tháng ${m}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="row g-3 mb-3">
                    <div class="col-6 col-md-3"><div class="stat-card"><div class="stat-number"><fmt:formatNumber value="${totalRevenue}" pattern="#,###"/>₫</div><div class="stat-label"><i class="bi bi-currency-dollar me-1"></i>Tổng doanh thu</div></div></div>
                    <div class="col-6 col-md-3"><div class="stat-card"><div class="stat-number"><fmt:formatNumber value="${monthlyRevenue}" pattern="#,###"/>₫</div><div class="stat-label"><i class="bi bi-bag-check me-1"></i>Doanh thu tháng này</div></div></div>
                    <div class="col-6 col-md-3"><div class="stat-card"><div class="stat-number" style="color:#dc3545;">87</div><div class="stat-label"><i class="bi bi-x-circle me-1"></i>Đơn hủy</div></div></div>
                    <div class="col-6 col-md-3"><div class="stat-card"><div class="stat-number">249K₫</div><div class="stat-label"><i class="bi bi-calculator me-1"></i>Trung bình/đơn</div></div></div>
                </div>
                <div class="card-box">
                    <div style="padding:16px 20px;border-bottom:1px solid var(--border);font-size:14px;font-weight:700;">Doanh thu theo tháng — 2025</div>
                    <div style="overflow-x:auto;">
                        <table class="admin-table">
                            <thead><tr><th>Tháng</th><th>Số đơn</th><th>Doanh thu</th><th>So tháng trước</th></tr></thead>
                            <tbody>
                                <c:set var="revenues" value="45,62,38,71,84,0,0,0,0,0,0,0"/>
                                <c:forEach begin="1" end="5" var="m">
                                <tr>
                                    <td>Tháng ${m}/2025</td>
                                    <td>${m * 23 + 40}</td>
                                    <td style="font-weight:700;color:var(--primary);">${m * 48500000}₫</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${m % 3 == 0}"><span class="growth-down"><i class="bi bi-arrow-down-right me-1"></i>-${m * 2}.1%</span></c:when>
                                            <c:otherwise><span class="growth-up"><i class="bi bi-arrow-up-right me-1"></i>+${m * 3}.${m}%</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                                </c:forEach>
                                <c:forEach begin="6" end="12" var="m">
                                <tr style="color:var(--text-muted);">
                                    <td>Tháng ${m}/2025</td>
                                    <td>—</td><td>—</td><td>—</td>
                                </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Tab: SP bán chạy -->
            <div class="tab-content-custom ${'products' eq tab ? 'show' : ''}" id="tab-products">
                <div class="card-box">
                    <div style="padding:16px 20px;border-bottom:1px solid var(--border);font-size:14px;font-weight:700;">Top 10 sản phẩm bán chạy nhất</div>
                    <div style="overflow-x:auto;">
                        <table class="admin-table">
                            <thead><tr><th>#</th><th>Ảnh</th><th>Tên sản phẩm</th><th>Danh mục</th><th>Đã bán</th><th>Doanh thu</th><th>Tỉ lệ</th></tr></thead>
                            <tbody>
                                <c:forEach var="p" items="${topProducts}" varStatus="loop">
                                <tr>
                                    <td style="font-weight:700;color:${loop.index < 3 ? 'var(--primary)' : 'var(--text-muted)'};">${loop.index + 1}</td>
                                    <td>
                                        <div class="prod-thumb-sm">
                                            <img src="${pageContext.request.contextPath}${not empty p.images ? p.images[0].imageUrl : '/assets/images/no-image.svg'}" 
                                                 alt="${p.name}">
                                        </div>
                                    </td>
                                    <td style="font-weight:500;max-width:200px;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;">
                                        <c:out value="${p.name}"/>
                                    </td>
                                    <td style="color:var(--text-muted);"><c:out value="${p.category.name}"/></td>
                                    <td><strong>—</strong></td>
                                    <td style="color:var(--primary);font-weight:700;">
                                        <fmt:formatNumber value="${p.price}" pattern="#,###"/>₫
                                    </td>
                                    <td style="min-width:100px;">
                                        <div style="font-size:11px;color:var(--text-muted);">${100 - loop.index * 8}%</div>
                                        <div class="prog-bar"><div class="prog-fill" style="width:${100 - loop.index * 8}%;"></div></div>
                                    </td>
                                </tr>
                                </c:forEach>
                                <c:if test="${empty topProducts}">
                                    <tr><td colspan="7" class="text-center py-4 text-muted">Chưa có dữ liệu.</td></tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Tab: Khách hàng -->
            <div class="tab-content-custom ${'customers' eq tab ? 'show' : ''}" id="tab-customers">
                <div class="row g-3 mb-3">
                    <div class="col-md-4"><div class="stat-card"><div class="stat-number">3.127</div><div class="stat-label"><i class="bi bi-people me-1"></i>Tổng khách hàng</div></div></div>
                    <div class="col-md-4"><div class="stat-card"><div class="stat-number" style="color:#2E7D32;">+148</div><div class="stat-label"><i class="bi bi-person-plus me-1"></i>Mới tháng này</div></div></div>
                    <div class="col-md-4"><div class="stat-card"><div class="stat-number">1.142</div><div class="stat-label"><i class="bi bi-bag me-1"></i>Khách có đơn hàng</div></div></div>
                </div>
                <div class="card-box">
                    <div style="padding:16px 20px;border-bottom:1px solid var(--border);font-size:14px;font-weight:700;">Top khách hàng chi tiêu nhiều nhất</div>
                    <table class="admin-table">
                        <thead><tr><th>#</th><th>Khách hàng</th><th>Email</th><th>Số đơn</th><th>Tổng chi tiêu</th></tr></thead>
                        <tbody>
                            <c:forEach begin="1" end="8" var="r">
                            <tr>
                                <td style="font-weight:700;color:${r <= 3 ? 'var(--primary)' : 'var(--text-muted)'};">${r}</td>
                                <td><strong>Khách hàng ${r}</strong></td>
                                <td style="color:var(--text-muted);">khach${r}@email.com</td>
                                <td>${(9-r) * 3 + 2}</td>
                                <td style="color:var(--primary);font-weight:700;">${(10-r) * 15000000}₫</td>
                            </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
