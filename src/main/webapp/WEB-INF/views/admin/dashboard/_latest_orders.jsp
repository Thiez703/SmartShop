<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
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