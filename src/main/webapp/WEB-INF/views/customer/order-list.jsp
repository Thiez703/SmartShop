<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Đơn hàng của tôi — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/order-list.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<c:set var="ctx"   value="${pageContext.request.contextPath}"/>
<c:set var="noImg" value="${ctx}/assets/images/no-image.svg"/>

<main class="page-wrapper">
<div class="container" style="max-width:800px;">
    <div class="page-heading">
        <i class="bi bi-receipt"></i> Đơn hàng của tôi
    </div>

    <!-- Status tabs — lọc theo trạng thái đơn hàng -->
    <div class="status-tabs">
        <button class="status-tab ${empty statusFilter ? 'active' : ''}"
                onclick="filterStatus('')">Tất cả</button>
        <button class="status-tab ${'PENDING'   eq statusFilter ? 'active' : ''}"
                onclick="filterStatus('PENDING')"><i class="bi bi-clock me-1"></i>Chờ xác nhận</button>
        <button class="status-tab ${'CONFIRMED' eq statusFilter ? 'active' : ''}"
                onclick="filterStatus('CONFIRMED')"><i class="bi bi-check-circle me-1"></i>Đã xác nhận</button>
        <button class="status-tab ${'SHIPPING'  eq statusFilter ? 'active' : ''}"
                onclick="filterStatus('SHIPPING')"><i class="bi bi-truck me-1"></i>Đang giao</button>
        <button class="status-tab ${'DELIVERED' eq statusFilter ? 'active' : ''}"
                onclick="filterStatus('DELIVERED')"><i class="bi bi-bag-check me-1"></i>Đã giao</button>
        <button class="status-tab ${'CANCELLED' eq statusFilter ? 'active' : ''}"
                onclick="filterStatus('CANCELLED')"><i class="bi bi-x-circle me-1"></i>Đã hủy</button>
    </div>

    <c:choose>
        <c:when test="${not empty orders}">
            <c:forEach var="order" items="${orders}">
            <div class="order-card">
                <div class="order-card-header">
                    <div>
                        <span class="order-code"><i class="bi bi-hash"></i>SS-${order.id}</span>
                        <span class="order-date ms-2">${order.createdAt}</span>
                    </div>
                    <%-- Badge trạng thái --%>
                    <c:choose>
                        <c:when test="${order.status == 'PENDING'}">
                            <span class="status-badge badge-pending"><i class="bi bi-clock"></i>Chờ xác nhận</span>
                        </c:when>
                        <c:when test="${order.status == 'CONFIRMED'}">
                            <span class="status-badge badge-confirmed"><i class="bi bi-check-circle"></i>Đã xác nhận</span>
                        </c:when>
                        <c:when test="${order.status == 'SHIPPING'}">
                            <span class="status-badge badge-shipping"><i class="bi bi-truck"></i>Đang giao hàng</span>
                        </c:when>
                        <c:when test="${order.status == 'DELIVERED'}">
                            <span class="status-badge badge-delivered"><i class="bi bi-bag-check"></i>Đã giao hàng</span>
                        </c:when>
                        <c:when test="${order.status == 'CANCELLED'}">
                            <span class="status-badge badge-cancelled"><i class="bi bi-x-circle"></i>Đã hủy</span>
                        </c:when>
                    </c:choose>
                </div>

                <div class="order-card-body">
                    <%-- Ảnh sản phẩm (tối đa 3) --%>
                    <div class="order-product-imgs">
                        <c:forEach var="detail" items="${order.orderDetails}" varStatus="ds">
                            <c:if test="${ds.index < 3}">
                            <div class="order-product-img">
                                <c:choose>
                                    <c:when test="${not empty detail.product.images}">
                                        <img src="${pageContext.request.contextPath}${detail.product.images[0].imageUrl}"
                                             alt="${detail.product.name}"
                                             onerror="this.onerror=null;this.src='${noImg}'">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${noImg}" alt="${detail.product.name}">
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            </c:if>
                        </c:forEach>
                    </div>

                    <%-- Thông tin sản phẩm --%>
                    <div class="order-product-info">
                        <c:set var="detailCount" value="${fn:length(order.orderDetails)}"/>
                        <c:choose>
                            <c:when test="${detailCount > 0}">
                                <div class="order-product-name">
                                    ${order.orderDetails[0].product.name}
                                    <c:if test="${detailCount > 1}">
                                        + ${detailCount - 1} sản phẩm khác
                                    </c:if>
                                </div>
                                <div class="order-product-qty">Tổng ${detailCount} sản phẩm</div>
                            </c:when>
                            <c:otherwise>
                                <div class="order-product-name">Không có sản phẩm</div>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <div class="order-total">
                        <fmt:formatNumber value="${order.totalPrice}" type="number" groupingUsed="true"/>₫
                    </div>
                </div>

                <div class="order-card-footer">
                    <%-- Hủy đơn: chỉ khi PENDING hoặc CONFIRMED --%>
                    <c:if test="${order.status == 'PENDING' or order.status == 'CONFIRMED'}">
                        <button class="btn-cancel" data-order-id="${order.id}">
                            <i class="bi bi-x-circle me-1"></i>Hủy đơn
                        </button>
                    </c:if>
                    <%-- Đã nhận: chỉ khi SHIPPING --%>
                    <c:if test="${order.status == 'SHIPPING'}">
                        <button class="btn-received" data-order-id="${order.id}">
                            <i class="bi bi-bag-check me-1"></i>Đã nhận hàng
                        </button>
                    </c:if>
                    <a href="${ctx}/orders/detail?id=${order.id}" class="btn-detail">
                        <i class="bi bi-eye me-1"></i>Xem chi tiết
                    </a>
                </div>
            </div>
            </c:forEach>

            <%-- Phân trang đơn hàng --%>
            <c:if test="${totalPages > 1}">
            <div class="paging" style="justify-content:center;margin-top:20px;">
                <button class="page-btn ${currentPage <= 1 ? 'disabled' : ''}"
                        onclick="goPage(1)">|&lt;</button>
                <button class="page-btn ${currentPage <= 1 ? 'disabled' : ''}"
                        onclick="goPage(${currentPage - 1})">&lt;</button>
                <c:forEach begin="1" end="${totalPages}" var="p">
                    <c:choose>
                        <c:when test="${p == currentPage}">
                            <button class="page-btn active">${p}</button>
                        </c:when>
                        <c:when test="${p == 1 or p == totalPages or (p >= currentPage-2 and p <= currentPage+2)}">
                            <button class="page-btn" onclick="goPage(${p})">${p}</button>
                        </c:when>
                        <c:when test="${(p == currentPage-3 and currentPage > 4) or (p == currentPage+3 and currentPage < totalPages-3)}">
                            <span class="page-btn" style="pointer-events:none;border:none;">…</span>
                        </c:when>
                    </c:choose>
                </c:forEach>
                <button class="page-btn ${currentPage >= totalPages ? 'disabled' : ''}"
                        onclick="goPage(${currentPage + 1})">&gt;</button>
                <button class="page-btn ${currentPage >= totalPages ? 'disabled' : ''}"
                        onclick="goPage(${totalPages})">&gt;|</button>
            </div>
            </c:if>
        </c:when>

        <%-- Không có đơn hàng --%>
        <c:otherwise>
            <div class="text-center py-5">
                <i class="bi bi-receipt" style="font-size:56px;color:var(--text-muted);"></i>
                <p class="mt-3 mb-1" style="font-size:16px;font-weight:600;">Bạn chưa có đơn hàng nào</p>
                <p style="font-size:13px;color:var(--text-muted);">Hãy mua sắm và đặt hàng để xem lịch sử đơn hàng tại đây.</p>
                <a href="${ctx}/products" class="btn btn-primary mt-2"
                   style="border-radius:20px;padding:8px 24px;font-size:14px;font-weight:600;">
                    <i class="bi bi-bag me-1"></i> Mua sắm ngay
                </a>
            </div>
        </c:otherwise>
    </c:choose>

</div>
</main>

<script>
function filterStatus(status) {
    var url = new URL(window.location.href);
    if (status) {
        url.searchParams.set('status', status);
    } else {
        url.searchParams.delete('status');
    }
    url.searchParams.delete('page');
    window.location.href = url.toString();
}
function goPage(p) {
    var url = new URL(window.location.href);
    url.searchParams.set('page', p);
    window.location.href = url.toString();
}

var ctx = '${pageContext.request.contextPath}';

document.addEventListener('DOMContentLoaded', function () {

    document.querySelectorAll('.btn-cancel').forEach(function (btn) {
        btn.addEventListener('click', function () {
            var orderId = this.dataset.orderId;
            var reason = prompt('Nhập lý do hủy đơn hàng #' + orderId + ':');
            if (reason === null) return;
            if (!reason.trim()) {
                alert('Vui lòng nhập lý do hủy đơn.');
                return;
            }
            submitOrderAction(orderId, 'cancel', reason.trim());
        });
    });

    document.querySelectorAll('.btn-received').forEach(function (btn) {
        btn.addEventListener('click', function () {
            var orderId = this.dataset.orderId;
            if (!confirm('Xác nhận bạn đã nhận được đơn hàng #' + orderId + '?')) return;
            submitOrderAction(orderId, 'confirm_received', null);
        });
    });

    function submitOrderAction(orderId, action, cancelReason) {
        var form = document.createElement('form');
        form.method = 'POST';
        form.action = ctx + '/orders/detail';

        var params = { orderId: orderId, action: action };
        if (cancelReason) params.cancelReason = cancelReason;

        Object.keys(params).forEach(function (name) {
            var input = document.createElement('input');
            input.type = 'hidden';
            input.name = name;
            input.value = params[name];
            form.appendChild(input);
        });
        document.body.appendChild(form);
        form.submit();
    }
});
</script>

<c:set var="extraJs" value="/assets/js/pages/order-list.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
