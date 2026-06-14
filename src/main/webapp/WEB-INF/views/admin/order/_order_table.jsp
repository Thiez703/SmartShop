<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<div class="card-box">
    <div style="overflow-x:auto;">
        <table class="admin-table">
            <thead><tr><th>Mã đơn</th><th>Khách hàng</th><th>Ngày đặt</th><th>Tổng tiền</th><th>Trạng thái</th><th>Hành động</th></tr></thead>
            <tbody>
                <c:forEach var="o" items="${orders}">
                <tr>
                    <td><strong>#SS-${o.id}</strong></td>
                    <td><c:out value="${o.user.fullname}"/></td>
                    <td><c:out value="${o.formattedCreatedAt}"/></td>

                    <td style="font-weight:700;color:var(--primary);">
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
                        <form action="${pageContext.request.contextPath}/admin/orders" method="POST" style="display:inline;">
                            <input type="hidden" name="action" value="updateStatus">
                            <input type="hidden" name="id" value="${o.id}">
                            <select name="status" class="filter-input py-1" onchange="this.form.submit()" style="font-size:13px;min-width:140px;">
                                <option value="PENDING" ${o.status == 'PENDING' ? 'selected' : ''}>Chờ xác nhận</option>
                                <option value="CONFIRMED" ${o.status == 'CONFIRMED' ? 'selected' : ''}>Đã xác nhận</option>
                                <option value="SHIPPING" ${o.status == 'SHIPPING' ? 'selected' : ''}>Đang giao</option>
                                <option value="DELIVERED" ${o.status == 'DELIVERED' ? 'selected' : ''}>Đã giao</option>
                                <option value="CANCELLED" ${o.status == 'CANCELLED' ? 'selected' : ''}>Hủy đơn</option>
                            </select>
                        </form>
                        <a href="${pageContext.request.contextPath}/admin/orders?id=${o.id}"
                           class="btn-icon view ms-1" title="Xem chi tiết">
                            <i class="bi bi-eye"></i>
                        </a>
                    </td>
                </tr>
                </c:forEach>
                <c:if test="${empty orders}">
                    <tr><td colspan="6" class="text-center py-4 text-muted">Không có đơn hàng nào.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>

    <%-- Pagination --%>
    <c:if test="${totalPages > 1}">
    <div class="admin-paging">
        <c:url var="pageUrl" value="/admin/orders">
            <c:if test="${not empty status}"><c:param name="status" value="${status}"/></c:if>
            <c:if test="${not empty keyword}"><c:set var="filterQs" value="${filterQs}&keyword=${keyword}"/><c:param name="keyword" value="${keyword}"/></c:if>
        </c:url>
        <a href="${pageUrl}&page=1" class="page-btn-sm ${currentPage == 1 ? 'disabled' : ''}">|&lt;</a>
        <a href="${pageUrl}&page=${currentPage > 1 ? currentPage - 1 : 1}" class="page-btn-sm ${currentPage == 1 ? 'disabled' : ''}">&lt;</a>
        <c:forEach begin="1" end="${totalPages}" var="p">
            <c:if test="${p >= currentPage - 2 && p <= currentPage + 2}">
                <a href="${pageUrl}&page=${p}" class="page-btn-sm ${p == currentPage ? 'active' : ''}">${p}</a>
            </c:if>
        </c:forEach>
        <a href="${pageUrl}&page=${currentPage < totalPages ? currentPage + 1 : totalPages}" class="page-btn-sm ${currentPage == totalPages ? 'disabled' : ''}">&gt;</a>
        <a href="${pageUrl}&page=${totalPages}" class="page-btn-sm ${currentPage == totalPages ? 'disabled' : ''}">&gt;|</a>
        <span style="font-size:12px;color:var(--text-muted);margin-left:8px;">Trang ${currentPage}/${totalPages}</span>
    </div>
    </c:if>
</div>