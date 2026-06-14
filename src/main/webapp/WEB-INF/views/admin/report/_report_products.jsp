<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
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
                                <img src="${pageContext.request.contextPath}${p.mainImageUrl}"
                                     alt="${p.name}"
                                     onerror="this.src='${pageContext.request.contextPath}/assets/images/no-image.svg'">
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