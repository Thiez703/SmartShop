<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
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