<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="activePage" value="orders" scope="request"/>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Chi tiết đơn hàng #SS-${order.id} — SmartShop Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${ctx}/assets/css/style.css">
<link rel="stylesheet" href="${ctx}/assets/css/admin/admin-sidebar.css">
<link rel="stylesheet" href="${ctx}/assets/css/admin/order-management.css">
<style>
    .detail-section { background:#fff; border-radius:12px; padding:20px 24px; margin-bottom:20px; box-shadow:0 1px 4px rgba(0,0,0,.06); }
    .detail-section-title { font-size:14px; font-weight:700; color:var(--text-dark,#1a1a2e); margin-bottom:14px; display:flex; align-items:center; gap:8px; }
    .info-row { display:flex; gap:12px; font-size:13px; padding:6px 0; border-bottom:1px solid #f0f0f0; }
    .info-row:last-child { border-bottom:none; }
    .info-label { width:140px; flex-shrink:0; color:#757575; font-weight:500; }
    .info-value { flex:1; color:#1a1a2e; }
    .prod-thumb { width:44px; height:44px; border-radius:8px; overflow:hidden; background:#f5f5f5; flex-shrink:0; }
    .prod-thumb img { width:100%; height:100%; object-fit:cover; }
    .prod-cell { display:flex; align-items:center; gap:10px; }
</style>
</head>
<body>
<div class="admin-layout">
    <jsp:include page="/WEB-INF/views/admin/layout/admin-sidebar.jsp"/>
    <div class="admin-main">
        <div class="admin-topbar">
            <div class="topbar-title">
                <a href="${ctx}/admin/orders" class="text-decoration-none text-muted me-2">
                    <i class="bi bi-arrow-left"></i>
                </a>
                <i class="bi bi-receipt me-2 text-primary"></i>Chi tiết đơn hàng
                <span class="ms-2 text-muted" style="font-size:14px;font-weight:500;">#SS-${order.id}</span>
            </div>
        </div>

        <div class="admin-content">

            <%-- Alert messages --%>
            <c:if test="${not empty param.success}">
                <div class="alert alert-success alert-dismissible fade show" style="border-radius:10px;font-size:14px;">
                    <i class="bi bi-check-circle me-2"></i>Cập nhật trạng thái thành công.
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>
            <c:if test="${not empty param.error}">
                <div class="alert alert-danger alert-dismissible fade show" style="border-radius:10px;font-size:14px;">
                    <i class="bi bi-exclamation-circle me-2"></i>Có lỗi xảy ra, vui lòng thử lại.
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="row g-4">

                <!-- Left col -->
                <div class="col-lg-8">

                    <!-- Products -->
                    <div class="detail-section">
                        <div class="detail-section-title">
                            <i class="bi bi-box-seam text-primary"></i>Sản phẩm đặt hàng
                        </div>
                        <div style="overflow-x:auto;">
                            <table class="admin-table">
                                <thead>
                                    <tr>
                                        <th>Sản phẩm</th>
                                        <th>Đơn giá</th>
                                        <th>SL</th>
                                        <th>Thành tiền</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="detail" items="${order.orderDetails}">
                                    <tr>
                                        <td>
                                            <div class="prod-cell">
                                                <div class="prod-thumb">
                                                    <c:choose>
                                                        <c:when test="${not empty detail.product.images}">
                                                            <img src="${ctx}${detail.product.images[0].imageUrl}"
                                                                 alt="${detail.productName}"
                                                                 onerror="this.src='${ctx}/assets/images/no-image.png'">
                                                        </c:when>
                                                        <c:otherwise>
                                                            <img src="${ctx}/assets/images/no-image.png" alt="${detail.productName}">
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                                <span style="font-size:13px;font-weight:500;">${detail.productName}</span>
                                            </div>
                                        </td>
                                        <td><fmt:formatNumber value="${detail.price}" pattern="#,###"/>₫</td>
                                        <td>${detail.quantity}</td>
                                        <td style="font-weight:700;color:var(--primary,#F37021);">
                                            <fmt:formatNumber value="${detail.price * detail.quantity}" pattern="#,###"/>₫
                                        </td>
                                    </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                        <div class="text-end mt-3" style="font-size:15px;font-weight:700;">
                            Tổng cộng:
                            <span style="color:var(--primary,#F37021);">
                                <fmt:formatNumber value="${order.totalPrice}" pattern="#,###"/>₫
                            </span>
                        </div>
                    </div>

                    <!-- Delivery info -->
                    <div class="detail-section">
                        <div class="detail-section-title">
                            <i class="bi bi-geo-alt-fill text-primary"></i>Thông tin giao hàng
                        </div>
                        <c:choose>
                            <c:when test="${not empty order.address}">
                                <div class="info-row">
                                    <span class="info-label">Người nhận</span>
                                    <span class="info-value">${order.address.fullname} — ${order.address.phone}</span>
                                </div>
                                <div class="info-row">
                                    <span class="info-label">Địa chỉ</span>
                                    <span class="info-value">
                                        ${order.address.detail}, ${order.address.district}, ${order.address.province}
                                    </span>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <p class="text-muted" style="font-size:13px;">Chưa có thông tin địa chỉ.</p>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <%-- Lý do hủy --%>
                    <c:if test="${order.status == 'CANCELLED' and not empty order.cancelReason}">
                    <div class="alert alert-danger" style="border-radius:10px;font-size:14px;">
                        <i class="bi bi-x-circle me-2"></i>
                        <strong>Lý do hủy:</strong> ${order.cancelReason}
                    </div>
                    </c:if>

                </div>

                <!-- Right col -->
                <div class="col-lg-4">

                    <!-- Order summary -->
                    <div class="detail-section">
                        <div class="detail-section-title">
                            <i class="bi bi-info-circle text-primary"></i>Thông tin đơn hàng
                        </div>
                        <div class="info-row">
                            <span class="info-label">Mã đơn</span>
                            <span class="info-value"><strong>#SS-${order.id}</strong></span>
                        </div>
                        <div class="info-row">
                            <span class="info-label">Khách hàng</span>
                            <span class="info-value">${order.user.fullname}</span>
                        </div>
                        <div class="info-row">
                            <span class="info-label">Email</span>
                            <span class="info-value">${order.user.email}</span>
                        </div>
                        <div class="info-row">
                            <span class="info-label">Ngày đặt</span>
                            <span class="info-value">${order.formattedCreatedAt}</span>
                        </div>
                        <div class="info-row">
                            <span class="info-label">Trạng thái</span>
                            <span class="info-value">
                                <c:choose>
                                    <c:when test="${order.status == 'PENDING'}"><span class="status-badge badge-pending"><i class="bi bi-clock"></i>Chờ xác nhận</span></c:when>
                                    <c:when test="${order.status == 'CONFIRMED'}"><span class="status-badge badge-confirmed"><i class="bi bi-check-circle"></i>Đã xác nhận</span></c:when>
                                    <c:when test="${order.status == 'SHIPPING'}"><span class="status-badge badge-shipping"><i class="bi bi-truck"></i>Đang giao</span></c:when>
                                    <c:when test="${order.status == 'DELIVERED'}"><span class="status-badge badge-delivered"><i class="bi bi-bag-check"></i>Đã giao</span></c:when>
                                    <c:when test="${order.status == 'CANCELLED'}"><span class="status-badge badge-cancelled"><i class="bi bi-x-circle"></i>Đã hủy</span></c:when>
                                </c:choose>
                            </span>
                        </div>
                        <div class="info-row">
                            <span class="info-label">Thanh toán</span>
                            <span class="info-value">COD — ${order.status == 'DELIVERED' ? 'Đã thanh toán' : 'Chưa thanh toán'}</span>
                        </div>
                    </div>

                    <!-- Update status -->
                    <c:if test="${order.status != 'DELIVERED' and order.status != 'CANCELLED'}">
                    <div class="detail-section">
                        <div class="detail-section-title">
                            <i class="bi bi-arrow-repeat text-primary"></i>Cập nhật trạng thái
                        </div>
                        <form action="${ctx}/admin/orders" method="POST">
                            <input type="hidden" name="action" value="updateStatus">
                            <input type="hidden" name="id" value="${order.id}">
                            <select name="status" class="form-select form-select-sm mb-3" style="border-radius:8px;font-size:13px;">
                                <option value="PENDING"   ${order.status == 'PENDING'   ? 'selected' : ''}>Chờ xác nhận</option>
                                <option value="CONFIRMED" ${order.status == 'CONFIRMED' ? 'selected' : ''}>Đã xác nhận</option>
                                <option value="SHIPPING"  ${order.status == 'SHIPPING'  ? 'selected' : ''}>Đang giao</option>
                                <option value="DELIVERED" ${order.status == 'DELIVERED' ? 'selected' : ''}>Đã giao</option>
                                <option value="CANCELLED" ${order.status == 'CANCELLED' ? 'selected' : ''}>Hủy đơn</option>
                            </select>
                            <button type="submit" class="btn btn-primary btn-sm w-100" style="border-radius:8px;font-size:13px;">
                                <i class="bi bi-check-lg me-1"></i>Lưu thay đổi
                            </button>
                        </form>
                    </div>
                    </c:if>

                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
