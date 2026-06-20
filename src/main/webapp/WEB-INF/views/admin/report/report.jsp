<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="activePage" value="reports" scope="request"/>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Báo cáo & Thống kê — SmartShop Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-sidebar.css?v=2">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-global.css?v=2">
<style>
    /* Bổ sung thêm css để tối ưu layout cho trang báo cáo */
    .stat-card {
        height: 100%;
    }
    .filter-bar-custom {
        background: #ffffff;
        border-radius: var(--radius-lg);
        padding: 16px 24px;
        box-shadow: var(--shadow-sm);
        border: 1px solid rgba(226, 232, 240, 0.6);
        margin-bottom: 24px;
    }
    .table-responsive {
        border-radius: 0 0 var(--radius-lg) var(--radius-lg);
    }
    .card-box-head {
        border-radius: var(--radius-lg) var(--radius-lg) 0 0;
    }
</style>
</head>
<body>
<div class="admin-layout">
    <jsp:include page="/WEB-INF/views/admin/layout/admin-sidebar.jsp"/>
    <div class="admin-main">
        <c:set var="topbarTitle" value="Báo cáo & Thống kê" scope="request"/>
        <c:set var="topbarIcon"  value="bi bi-bar-chart-line-fill" scope="request"/>
        <jsp:include page="/WEB-INF/views/admin/layout/admin-topbar.jsp"/>

        <div class="admin-content">

            <!-- Dashboard Stats Grid (Compact) -->
            <div class="card shadow-sm border-0 mb-4" style="border-radius: var(--radius-lg); overflow: hidden;">
                <!-- Nhóm 1: Doanh thu & Đơn hàng -->
                <div class="row g-0 border-bottom">
                    <div class="col-xl-3 col-md-6 border-end p-4">
                        <div class="d-flex align-items-center gap-3">
                            <div class="stat-icon-wrap stat-icon-orange flex-shrink-0" style="width: 50px; height: 50px;"><i class="bi bi-currency-dollar fs-4"></i></div>
                            <div>
                                <div class="text-muted fw-bold mb-1" style="font-size:12px; text-transform:uppercase; letter-spacing:0.5px;">Tổng doanh thu</div>
                                <h4 class="fw-bold m-0" style="color:var(--text-main);"><fmt:formatNumber value="${totalRevenue}" pattern="#,###"/>₫</h4>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-3 col-md-6 border-end p-4">
                        <div class="d-flex align-items-center gap-3">
                            <div class="stat-icon-wrap stat-icon-blue flex-shrink-0" style="width: 50px; height: 50px;"><i class="bi bi-graph-up-arrow fs-4"></i></div>
                            <div>
                                <div class="text-muted fw-bold mb-1" style="font-size:12px; text-transform:uppercase; letter-spacing:0.5px;">Doanh thu tháng</div>
                                <h4 class="fw-bold m-0" style="color:var(--text-main);"><fmt:formatNumber value="${monthlyRevenue}" pattern="#,###"/>₫</h4>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-3 col-md-6 border-end p-4">
                        <div class="d-flex align-items-center gap-3">
                            <div class="stat-icon-wrap flex-shrink-0" style="width: 50px; height: 50px; background:#f1f5f9; color:var(--text-muted);"><i class="bi bi-calculator fs-4"></i></div>
                            <div>
                                <div class="text-muted fw-bold mb-1" style="font-size:12px; text-transform:uppercase; letter-spacing:0.5px;">Giá trị TB / đơn</div>
                                <h4 class="fw-bold m-0" style="color:var(--text-main);">
                                    <c:choose>
                                        <c:when test="${nonCancelledCount > 0}"><fmt:formatNumber value="${totalRevenue / nonCancelledCount}" pattern="#,###"/>₫</c:when>
                                        <c:otherwise>—</c:otherwise>
                                    </c:choose>
                                </h4>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-3 col-md-6 p-4 bg-white">
                        <div class="d-flex align-items-center gap-3">
                            <div class="stat-icon-wrap flex-shrink-0" style="width: 50px; height: 50px; background:#fee2e2; color:#be123c;"><i class="bi bi-x-circle fs-4"></i></div>
                            <div>
                                <div class="text-muted fw-bold mb-1" style="font-size:12px; text-transform:uppercase; letter-spacing:0.5px;">Đơn bị hủy</div>
                                <h4 class="fw-bold m-0" style="color:#be123c;">${cancelledCount}</h4>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Nhóm 2: Khách hàng -->
                <div class="row g-0" style="background-color: #f8fafc;">
                    <div class="col-xl-4 col-md-4 border-end p-4">
                        <div class="d-flex align-items-center gap-3">
                            <div class="stat-icon-wrap stat-icon-green flex-shrink-0" style="width: 50px; height: 50px;"><i class="bi bi-people fs-4"></i></div>
                            <div>
                                <div class="text-muted fw-bold mb-1" style="font-size:12px; text-transform:uppercase; letter-spacing:0.5px;">Tổng khách hàng</div>
                                <h4 class="fw-bold m-0" style="color:var(--text-main);"><fmt:formatNumber value="${totalCustomers}" pattern="#,###"/></h4>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-4 col-md-4 border-end p-4">
                        <div class="d-flex align-items-center gap-3">
                            <div class="stat-icon-wrap stat-icon-purple flex-shrink-0" style="width: 50px; height: 50px;"><i class="bi bi-person-plus fs-4"></i></div>
                            <div>
                                <div class="text-muted fw-bold mb-1" style="font-size:12px; text-transform:uppercase; letter-spacing:0.5px;">Khách mới (Tháng này)</div>
                                <h4 class="fw-bold m-0" style="color:#2E7D32;">+<fmt:formatNumber value="${newCustomersMonth}" pattern="#,###"/></h4>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-4 col-md-4 p-4">
                        <div class="d-flex align-items-center gap-3">
                            <div class="stat-icon-wrap flex-shrink-0" style="width: 50px; height: 50px; background:#e0f2fe; color:#0369a1;"><i class="bi bi-bag-check fs-4"></i></div>
                            <div>
                                <div class="text-muted fw-bold mb-1" style="font-size:12px; text-transform:uppercase; letter-spacing:0.5px;">Khách đã mua hàng</div>
                                <h4 class="fw-bold m-0" style="color:#0369a1;">${customersWithOrders}</h4>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Bảng dữ liệu -->
            <div class="row g-4">
                <!-- Bảng doanh thu -->
                <div class="col-xl-6">
                    <div class="card-box h-100 mb-0">
                        <div class="card-box-head d-flex justify-content-between align-items-center flex-wrap gap-2">
                            <h3 class="section-heading m-0"><i class="bi bi-graph-up text-white"></i>Doanh thu theo tháng</h3>
                            <form method="GET" action="" class="d-flex align-items-center m-0">
                                <c:if test="${not empty fromDate}"><input type="hidden" name="fromDate" value="${fromDate}"></c:if>
                                <c:if test="${not empty toDate}"><input type="hidden" name="toDate" value="${toDate}"></c:if>
                                <select name="year" class="form-select form-select-sm border-0" style="min-width: 100px; border-radius: 8px; cursor: pointer; box-shadow: 0 2px 8px rgba(0,0,0,0.1);" onchange="this.form.submit()">
                                    <c:forEach begin="2023" end="${year + 1}" var="y">
                                        <option value="${y}" ${y == year ? 'selected' : ''}>Năm ${y}</option>
                                    </c:forEach>
                                </select>
                            </form>
                        </div>
                        <div class="table-responsive">
                            <table class="admin-table">
                                <thead>
                                    <tr>
                                        <th style="padding-left:24px;">Tháng</th>
                                        <th class="text-center">Số đơn</th>
                                        <th class="text-end" style="padding-right:24px;">Doanh thu</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach begin="1" end="12" var="m">
                                    <c:set var="rowData" value="${revenueByMonth[m]}"/>
                                    <tr>
                                        <td style="padding-left:24px; font-weight: 500;">Tháng ${m} / ${year}</td>
                                        <c:choose>
                                            <c:when test="${rowData[0] > 0}">
                                                <td class="text-center"><span class="badge" style="background: #e2e8f0; color: #475569; font-size: 13px;">${rowData[0]}</span></td>
                                                <td class="text-end" style="padding-right:24px; font-weight:700; color:var(--primary);">
                                                    <fmt:formatNumber value="${rowData[1]}" pattern="#,###"/>₫
                                                </td>
                                            </c:when>
                                            <c:otherwise>
                                                <td class="text-center" style="color:var(--text-muted);">—</td>
                                                <td class="text-end" style="padding-right:24px; color:var(--text-muted);">—</td>
                                            </c:otherwise>
                                        </c:choose>
                                    </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- Bảng sản phẩm -->
                <div class="col-xl-6">
                    <div class="card-box h-100 mb-0">
                        <div class="card-box-head d-flex justify-content-between align-items-center flex-wrap gap-2">
                            <h3 class="section-heading m-0"><i class="bi bi-star-fill text-white" style="background: #f59e0b;"></i>Top 10 sản phẩm bán chạy</h3>
                            <form method="GET" action="" class="d-flex align-items-center gap-2 m-0">
                                <c:if test="${not empty param.year}"><input type="hidden" name="year" value="${param.year}"></c:if>
                                <input type="date" name="fromDate" value="${fromDate}" class="form-control form-control-sm border-0" style="max-width: 125px; border-radius: 6px; box-shadow: 0 2px 8px rgba(0,0,0,0.1);">
                                <span class="text-white" style="font-size: 13px; font-weight: 500;">đến</span>
                                <input type="date" name="toDate" value="${toDate}" class="form-control form-control-sm border-0" style="max-width: 125px; border-radius: 6px; box-shadow: 0 2px 8px rgba(0,0,0,0.1);">
                                <button type="submit" class="btn btn-sm btn-light py-1 px-2" style="border-radius: 6px; font-weight: 600; box-shadow: 0 2px 8px rgba(0,0,0,0.1);"><i class="bi bi-funnel-fill text-primary"></i></button>
                                <c:if test="${not empty fromDate or not empty toDate}">
                                    <a href="?year=${year}" class="btn btn-sm btn-danger py-1 px-2" title="Xóa bộ lọc" style="border-radius: 6px; box-shadow: 0 2px 8px rgba(0,0,0,0.1);"><i class="bi bi-x-lg"></i></a>
                                </c:if>
                            </form>
                        </div>
                        <div class="table-responsive">
                            <table class="admin-table">
                                <thead>
                                    <tr>
                                        <th style="padding-left:24px; width: 50px;">#</th>
                                        <th>Sản phẩm</th>
                                        <th class="text-center">Đã bán</th>
                                        <th class="text-end" style="padding-right:24px;">Đơn giá</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="p" items="${topProducts}" varStatus="loop">
                                    <tr>
                                        <td style="padding-left:24px; font-weight:700; font-size: 16px; color:${loop.index == 0 ? '#fbbf24' : loop.index == 1 ? '#94a3b8' : loop.index == 2 ? '#b45309' : 'var(--text-muted)'};">
                                            ${loop.index + 1}
                                        </td>
                                        <td>
                                            <div class="d-flex align-items-center gap-3">
                                                <div class="prod-thumb-sm flex-shrink-0" style="width: 44px; height: 44px;">
                                                    <img src="${pageContext.request.contextPath}${p.mainImageUrl}"
                                                         alt="${p.name}"
                                                         onerror="this.src='${pageContext.request.contextPath}/assets/images/no-image.svg'">
                                                </div>
                                                <div style="min-width: 0;">
                                                    <div class="text-truncate" style="font-weight:600; font-size: 14px; color: var(--text-main); max-width: 220px;" title="<c:out value='${p.name}'/>">
                                                        <c:out value="${p.name}"/>
                                                    </div>
                                                    <div style="font-size: 12px; color: var(--text-muted); margin-top: 2px;">
                                                        <c:out value="${p.category.name}"/>
                                                    </div>
                                                </div>
                                            </div>
                                        </td>
                                        <td class="text-center">
                                            <span style="font-weight: 700; color: #0f766e; background: #ccfbf1; padding: 4px 10px; border-radius: 6px; font-size: 13px;">
                                                ${soldCounts[p.id]}
                                            </span>
                                        </td>
                                        <td class="text-end" style="padding-right:24px; color:var(--primary); font-weight:700;">
                                            <fmt:formatNumber value="${p.price}" pattern="#,###"/>₫
                                        </td>
                                    </tr>
                                    </c:forEach>
                                    <c:if test="${empty topProducts}">
                                        <tr><td colspan="4" class="text-center py-5 text-muted">
                                            <i class="bi bi-inbox fs-1 d-block mb-2 opacity-50"></i>
                                            Chưa có dữ liệu sản phẩm trong khoảng thời gian này.
                                        </td></tr>
                                    </c:if>
                                </tbody>
                            </table>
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
