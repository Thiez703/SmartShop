<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="activePage" value="orders" scope="request"/>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Quản lý đơn hàng — SmartShop Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-sidebar.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/order-management.css">
</head>
<body>
<div class="admin-layout">
    <jsp:include page="/WEB-INF/views/admin/layout/admin-sidebar.jsp"/>
    <div class="admin-main">
        <c:set var="topbarTitle" value="Quản lý đơn hàng" scope="request"/>
        <c:set var="topbarIcon"  value="bi bi-receipt" scope="request"/>
        <jsp:include page="/WEB-INF/views/admin/layout/admin-topbar.jsp"/>
        
        <div class="admin-content">
            <!-- Filter -->
            <form method="GET" action="${pageContext.request.contextPath}/admin/orders" class="filter-bar">
                <div class="search-wrap">
                    <i class="bi bi-search"></i>
                    <input type="text" name="keyword" class="filter-input"
                           placeholder="Tìm mã đơn, tên khách..."
                           value="${not empty keyword ? keyword : ''}">
                </div>
                <select name="status" class="filter-select" onchange="this.form.submit()">
                    <option value="">Tất cả trạng thái</option>
                    <option value="PENDING"   ${status == 'PENDING'   ? 'selected' : ''}>Chờ xác nhận</option>
                    <option value="CONFIRMED" ${status == 'CONFIRMED' ? 'selected' : ''}>Đã xác nhận</option>
                    <option value="SHIPPING"  ${status == 'SHIPPING'  ? 'selected' : ''}>Đang giao</option>
                    <option value="DELIVERED" ${status == 'DELIVERED' ? 'selected' : ''}>Đã giao</option>
                    <option value="CANCELLED" ${status == 'CANCELLED' ? 'selected' : ''}>Đã hủy</option>
                </select>
                <button type="submit" class="btn btn-primary btn-sm">
                    <i class="bi bi-search me-1"></i>Tìm
                </button>
            </form>

            <!-- Table -->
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
                <c:if test="${totalPages > 1}">
                <div class="admin-paging">
                    <c:url var="pageUrl" value="/admin/orders">
                        <c:if test="${not empty status}"><c:param name="status" value="${status}"/></c:if>
                        <c:if test="${not empty keyword}"><c:param name="keyword" value="${keyword}"/></c:if>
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
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
