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
            <!-- Thống kê chính -->
            <div class="row row-cols-1 row-cols-md-2 row-cols-xl-4 g-3 mb-3">
                <div class="col">
                    <div class="stat-card">
                        <div class="stat-icon-wrap stat-icon-orange"><i class="bi bi-currency-dollar"></i></div>
                        <div class="stat-info">
                            <div class="stat-label">Tổng doanh thu</div>
                            <div class="stat-number"><fmt:formatNumber value="${totalRevenue}" pattern="#,###"/>₫</div>
                        </div>
                    </div>
                </div>
                <div class="col">
                    <div class="stat-card">
                        <div class="stat-icon-wrap stat-icon-blue"><i class="bi bi-graph-up-arrow"></i></div>
                        <div class="stat-info">
                            <div class="stat-label">Doanh thu tháng này</div>
                            <div class="stat-number"><fmt:formatNumber value="${monthlyRevenue}" pattern="#,###"/>₫</div>
                        </div>
                    </div>
                </div>
                <div class="col">
                    <div class="stat-card">
                        <div class="stat-icon-wrap stat-icon-green"><i class="bi bi-people"></i></div>
                        <div class="stat-info">
                            <div class="stat-label">Tổng khách hàng</div>
                            <div class="stat-number"><fmt:formatNumber value="${totalCustomers}" pattern="#,###"/></div>
                        </div>
                    </div>
                </div>
                <div class="col">
                    <div class="stat-card">
                        <div class="stat-icon-wrap stat-icon-purple"><i class="bi bi-person-plus"></i></div>
                        <div class="stat-info">
                            <div class="stat-label">Khách mới (tháng này)</div>
                            <div class="stat-number" style="color:#2E7D32;">+<fmt:formatNumber value="${newCustomersMonth}" pattern="#,###"/></div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Thống kê phụ -->
            <div class="row row-cols-1 row-cols-md-3 g-3 mb-4">
                <div class="col">
                    <div class="stat-card" style="padding:16px 24px;">
                        <div class="stat-icon-wrap" style="background:#f1f5f9; color:var(--text-muted); width:48px; height:48px; font-size:20px;"><i class="bi bi-calculator"></i></div>
                        <div class="stat-info">
                            <div class="stat-label">Giá trị trung bình / đơn</div>
                            <div class="stat-number" style="font-size:20px;">
                                <c:choose>
                                    <c:when test="${nonCancelledCount > 0}">
                                        <fmt:formatNumber value="${totalRevenue / nonCancelledCount}" pattern="#,###"/>₫
                                    </c:when>
                                    <c:otherwise>—</c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col">
                    <div class="stat-card" style="padding:16px 24px;">
                        <div class="stat-icon-wrap" style="background:#fee2e2; color:#be123c; width:48px; height:48px; font-size:20px;"><i class="bi bi-x-circle"></i></div>
                        <div class="stat-info">
                            <div class="stat-label">Đơn bị hủy</div>
                            <div class="stat-number" style="font-size:20px; color:#be123c;">${cancelledCount}</div>
                        </div>
                    </div>
                </div>
                <div class="col">
                    <div class="stat-card" style="padding:16px 24px;">
                        <div class="stat-icon-wrap" style="background:#e0f2fe; color:#0369a1; width:48px; height:48px; font-size:20px;"><i class="bi bi-bag-check"></i></div>
                        <div class="stat-info">
                            <div class="stat-label">Khách đã mua hàng</div>
                            <div class="stat-number" style="font-size:20px;">${customersWithOrders}</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Bộ lọc -->
            <div class="filter-bar-custom d-flex justify-content-between flex-wrap gap-3 align-items-center">
                <form method="GET" action="" class="d-flex align-items-center gap-3 flex-wrap m-0 w-100">
                    <div class="d-flex align-items-center gap-2">
                        <label class="text-nowrap" style="font-size:14px;font-weight:600;color:var(--text-main);"><i class="bi bi-calendar-event me-1 text-primary"></i>Năm (Doanh thu):</label>
                        <select name="year" class="filter-select" style="min-width: 100px;">
                            <c:forEach begin="2023" end="${year + 1}" var="y">
                                <option value="${y}" ${y == year ? 'selected' : ''}>${y}</option>
                            </c:forEach>
                        </select>
                    </div>
                    
                    <div class="d-none d-md-block" style="width:1px; height:24px; background:var(--border);"></div>
                    
                    <div class="d-flex align-items-center gap-2">
                        <label class="text-nowrap" style="font-size:14px;font-weight:600;color:var(--text-main);"><i class="bi bi-trophy me-1 text-primary"></i>Top sản phẩm từ:</label>
                        <input type="date" name="fromDate" value="${fromDate}" class="filter-select">
                        <label class="text-nowrap" style="font-size:14px;font-weight:600;color:var(--text-main);">đến</label>
                        <input type="date" name="toDate" value="${toDate}" class="filter-select">
                    </div>

                    <div class="d-flex align-items-center gap-2 ms-auto">
                        <button type="submit" class="btn btn-add py-2 px-3" style="font-size:14px; border-radius: 8px;">
                            <i class="bi bi-funnel"></i>Lọc dữ liệu
                        </button>
                        <c:if test="${not empty fromDate or not empty toDate}">
                            <a href="?" class="btn btn-outline-secondary py-2 px-3" style="font-size:14px; border-radius: 8px; font-weight: 500;">
                                Xóa bộ lọc
                            </a>
                        </c:if>
                    </div>
                </form>
            </div>

            <!-- Bảng dữ liệu -->
            <div class="row g-4">
                <!-- Bảng doanh thu -->
                <div class="col-xl-6">
                    <div class="card-box h-100 mb-0">
                        <div class="card-box-head">
                            <h3 class="section-heading"><i class="bi bi-graph-up text-white"></i>Doanh thu theo tháng — ${year}</h3>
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
                        <div class="card-box-head">
                            <h3 class="section-heading"><i class="bi bi-star-fill text-white" style="background: #f59e0b;"></i>Top 10 sản phẩm bán chạy nhất</h3>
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
