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
                    <form method="GET" action="" style="display:flex;gap:8px;align-items:center;flex-wrap:wrap;">
                        <input type="hidden" name="tab" value="revenue">
                        <select name="year" class="filter-select" onchange="this.form.submit()">
                            <c:forEach begin="2023" end="${year + 1}" var="y">
                                <option value="${y}" ${y == year ? 'selected' : ''}>${y}</option>
                            </c:forEach>
                        </select>
                    </form>
                </div>
                <div class="row g-3 mb-3">
                    <div class="col-6 col-md-3">
                        <div class="stat-card">
                            <div class="stat-number"><fmt:formatNumber value="${totalRevenue}" pattern="#,###"/>₫</div>
                            <div class="stat-label"><i class="bi bi-currency-dollar me-1"></i>Tổng doanh thu</div>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="stat-card">
                            <div class="stat-number"><fmt:formatNumber value="${monthlyRevenue}" pattern="#,###"/>₫</div>
                            <div class="stat-label"><i class="bi bi-bag-check me-1"></i>Doanh thu tháng này</div>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="stat-card">
                            <div class="stat-number" style="color:#dc3545;">${cancelledCount}</div>
                            <div class="stat-label"><i class="bi bi-x-circle me-1"></i>Đơn hủy</div>
                        </div>
                    </div>
                    <div class="col-6 col-md-3">
                        <div class="stat-card">
                            <div class="stat-number">
                                <c:choose>
                                    <c:when test="${nonCancelledCount > 0}">
                                        <fmt:formatNumber value="${totalRevenue / nonCancelledCount}" pattern="#,###"/>₫
                                    </c:when>
                                    <c:otherwise>—</c:otherwise>
                                </c:choose>
                            </div>
                            <div class="stat-label"><i class="bi bi-calculator me-1"></i>Trung bình/đơn</div>
                        </div>
                    </div>
                </div>
                <div class="card-box">
                    <div style="padding:16px 20px;border-bottom:1px solid var(--border);font-size:14px;font-weight:700;">
                        Doanh thu theo tháng — ${year}
                    </div>
                    <div style="overflow-x:auto;">
                        <table class="admin-table">
                            <thead>
                                <tr><th>Tháng</th><th>Số đơn</th><th>Doanh thu</th></tr>
                            </thead>
                            <tbody>
                                <c:forEach begin="1" end="12" var="m">
                                <c:set var="rowData" value="${revenueByMonth[m]}"/>
                                <tr>
                                    <td>Tháng ${m}/${year}</td>
                                    <c:choose>
                                        <c:when test="${rowData[0] > 0}">
                                            <td>${rowData[0]}</td>
                                            <td style="font-weight:700;color:var(--primary);">
                                                <fmt:formatNumber value="${rowData[1]}" pattern="#,###"/>₫
                                            </td>
                                        </c:when>
                                        <c:otherwise>
                                            <td style="color:var(--text-muted);">—</td>
                                            <td style="color:var(--text-muted);">—</td>
                                        </c:otherwise>
                                    </c:choose>
                                </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Tab: SP bán chạy -->
            <div class="tab-content-custom ${'products' eq tab ? 'show' : ''}" id="tab-products">
                <form method="GET" action="" class="filter-bar mb-3">
                    <input type="hidden" name="tab" value="products">
                    <div style="display:flex;gap:8px;align-items:center;flex-wrap:wrap;">
                        <label style="font-size:13px;font-weight:600;color:var(--text);">Từ ngày</label>
                        <input type="date" name="fromDate" value="${fromDate}" class="filter-select">
                        <label style="font-size:13px;font-weight:600;color:var(--text);">Đến ngày</label>
                        <input type="date" name="toDate"   value="${toDate}"   class="filter-select">
                        <button type="submit" class="btn btn-primary btn-sm" style="border-radius:8px;font-size:13px;">
                            <i class="bi bi-funnel me-1"></i>Lọc
                        </button>
                        <c:if test="${not empty fromDate or not empty toDate}">
                            <a href="?tab=products" class="btn btn-outline-secondary btn-sm" style="border-radius:8px;font-size:13px;">
                                Xóa lọc
                            </a>
                        </c:if>
                    </div>
                </form>
                <div class="card-box">
                    <div style="padding:16px 20px;border-bottom:1px solid var(--border);font-size:14px;font-weight:700;">
                        Top 10 sản phẩm bán chạy nhất
                    </div>
                    <div style="overflow-x:auto;">
                        <table class="admin-table">
                            <thead>
                                <tr><th>#</th><th>Ảnh</th><th>Tên sản phẩm</th><th>Danh mục</th><th>Đã bán</th><th>Đơn giá</th></tr>
                            </thead>
                            <tbody>
                                <c:forEach var="p" items="${topProducts}" varStatus="loop">
                                <tr>
                                    <td style="font-weight:700;color:${loop.index < 3 ? 'var(--primary)' : 'var(--text-muted)'};">
                                        ${loop.index + 1}
                                    </td>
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
                                    <td><strong>${soldCounts[p.id]}</strong></td>
                                    <td style="color:var(--primary);font-weight:700;">
                                        <fmt:formatNumber value="${p.price}" pattern="#,###"/>₫
                                    </td>
                                </tr>
                                </c:forEach>
                                <c:if test="${empty topProducts}">
                                    <tr><td colspan="6" class="text-center py-4 text-muted">Chưa có dữ liệu.</td></tr>
                                </c:if>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Tab: Khách hàng -->
            <div class="tab-content-custom ${'customers' eq tab ? 'show' : ''}" id="tab-customers">
                <div class="row g-3 mb-3">
                    <div class="col-md-4">
                        <div class="stat-card">
                            <div class="stat-number">
                                <fmt:formatNumber value="${totalCustomers}" pattern="#,###"/>
                            </div>
                            <div class="stat-label"><i class="bi bi-people me-1"></i>Tổng khách hàng</div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="stat-card">
                            <div class="stat-number" style="color:#2E7D32;">
                                +<fmt:formatNumber value="${newCustomersMonth}" pattern="#,###"/>
                            </div>
                            <div class="stat-label"><i class="bi bi-person-plus me-1"></i>Mới tháng này</div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="stat-card">
                            <div class="stat-number">
                                <fmt:formatNumber value="${customersWithOrders}" pattern="#,###"/>
                            </div>
                            <div class="stat-label"><i class="bi bi-bag me-1"></i>Khách có đơn hàng</div>
                        </div>
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
