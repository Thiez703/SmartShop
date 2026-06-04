<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Chi tiết đơn hàng — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/order-detail.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<c:set var="ctx"   value="${pageContext.request.contextPath}"/>
<c:set var="noImg" value="${ctx}/assets/images/no-image.svg"/>
<c:set var="s"     value="${order.status}"/>

<%-- Tính class cho từng bước của stepper dựa trên trạng thái đơn hàng --%>
<c:set var="step1Class" value="active"/>
<c:set var="step2Class" value=""/>
<c:set var="step3Class" value=""/>
<c:set var="step4Class" value=""/>
<c:if test="${s == 'CONFIRMED' or s == 'SHIPPING' or s == 'DELIVERED' or s == 'CANCELLED'}">
    <c:set var="step1Class" value="done"/>
</c:if>
<c:if test="${s == 'CONFIRMED'}">
    <c:set var="step2Class" value="active"/>
</c:if>
<c:if test="${s == 'SHIPPING' or s == 'DELIVERED'}">
    <c:set var="step2Class" value="done"/>
</c:if>
<c:if test="${s == 'SHIPPING'}">
    <c:set var="step3Class" value="active"/>
</c:if>
<c:if test="${s == 'DELIVERED'}">
    <c:set var="step3Class" value="done"/>
    <c:set var="step4Class" value="done"/>
</c:if>

<main class="page-wrapper">
<div class="container">
    <!-- Heading -->
    <div class="d-flex align-items-center justify-content-between flex-wrap gap-3 mb-4">
        <div>
            <div class="page-heading">
                <i class="bi bi-receipt"></i> Chi tiết đơn hàng
                <span style="font-size:14px;font-weight:500;color:var(--text-muted);">#SS-${order.id}</span>
            </div>
            <div style="font-size:13px;color:var(--text-muted);">Đặt ngày ${order.createdAt}</div>
        </div>
        <%-- Badge trạng thái --%>
        <c:choose>
            <c:when test="${s == 'PENDING'}">
                <span class="order-status-badge badge-pending"><i class="bi bi-clock"></i>Chờ xác nhận</span>
            </c:when>
            <c:when test="${s == 'CONFIRMED'}">
                <span class="order-status-badge badge-confirmed"><i class="bi bi-check-circle"></i>Đã xác nhận</span>
            </c:when>
            <c:when test="${s == 'SHIPPING'}">
                <span class="order-status-badge badge-shipping"><i class="bi bi-truck"></i>Đang giao hàng</span>
            </c:when>
            <c:when test="${s == 'DELIVERED'}">
                <span class="order-status-badge badge-delivered"><i class="bi bi-bag-check"></i>Đã giao hàng</span>
            </c:when>
            <c:when test="${s == 'CANCELLED'}">
                <span class="order-status-badge badge-cancelled"><i class="bi bi-x-circle"></i>Đã hủy</span>
            </c:when>
        </c:choose>
    </div>

    <%-- Progress Stepper (ẩn nếu đơn bị hủy) --%>
    <c:if test="${s != 'CANCELLED'}">
    <div class="progress-stepper">
        <div class="stepper-wrap">
            <div class="stepper-step ${step1Class}">
                <div class="step-circle"><i class="bi bi-bag-plus"></i></div>
                <div class="step-label">Đặt hàng</div>
                <div class="step-time">${order.createdAt}</div>
            </div>
            <div class="stepper-step ${step2Class}">
                <div class="step-circle"><i class="bi bi-check-circle"></i></div>
                <div class="step-label">Xác nhận</div>
                <div class="step-time">&nbsp;</div>
            </div>
            <div class="stepper-step ${step3Class}">
                <div class="step-circle"><i class="bi bi-truck"></i></div>
                <div class="step-label">Đang giao</div>
                <div class="step-time">&nbsp;</div>
            </div>
            <div class="stepper-step ${step4Class}">
                <div class="step-circle"><i class="bi bi-house-check"></i></div>
                <div class="step-label">Đã giao</div>
                <div class="step-time">&nbsp;</div>
            </div>
        </div>
    </div>
    </c:if>

    <%-- Lý do hủy --%>
    <c:if test="${s == 'CANCELLED' and not empty order.cancelReason}">
    <div class="alert alert-danger" style="border-radius:12px;font-size:14px;">
        <i class="bi bi-info-circle me-2"></i>
        <strong>Lý do hủy:</strong> ${order.cancelReason}
    </div>
    </c:if>

    <div class="row g-4">
        <!-- Left (8) -->
        <div class="col-lg-8">
            <!-- Products -->
            <div class="detail-card">
                <div class="detail-card-title"><i class="bi bi-box-seam"></i>Sản phẩm đặt hàng</div>
                <div style="overflow-x:auto;">
                    <table class="products-table">
                        <thead>
                            <tr>
                                <th>Sản phẩm</th>
                                <th>Giá</th>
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
                                                    <img src="${pageContext.request.contextPath}${detail.product.images[0].imageUrl}"
                                                         alt="${detail.product.name}"
                                                         onerror="this.onerror=null;this.src='${noImg}'">
                                                </c:when>
                                                <c:otherwise>
                                                    <img src="${noImg}" alt="${detail.product.name}">
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div class="prod-name">${detail.productName}</div>
                                        <c:if test="${s == 'DELIVERED'}">
                                            <c:choose>
                                                <c:when test="${reviewedProductIds.contains(detail.product.id)}">
                                                    <span style="font-size:11px;color:#2E7D32;font-weight:600;">
                                                        <i class="bi bi-check-circle-fill me-1"></i>Đã đánh giá
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <a href="${ctx}/review?orderId=${order.id}&productId=${detail.product.id}"
                                                       style="font-size:11px;color:var(--primary);font-weight:600;text-decoration:none;display:inline-flex;align-items:center;gap:3px;margin-top:4px;">
                                                        <i class="bi bi-star"></i>Đánh giá
                                                    </a>
                                                </c:otherwise>
                                            </c:choose>
                                        </c:if>
                                    </div>
                                </td>
                                <td><fmt:formatNumber value="${detail.price}" type="number" groupingUsed="true"/>₫</td>
                                <td>${detail.quantity}</td>
                                <td class="text-primary-custom">
                                    <fmt:formatNumber value="${detail.price * detail.quantity}"
                                                      type="number" groupingUsed="true"/>₫
                                </td>
                            </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Delivery info -->
            <div class="detail-card">
                <div class="detail-card-title"><i class="bi bi-geo-alt-fill text-primary"></i>Thông tin giao hàng</div>
                <div class="info-block">
                    <c:if test="${not empty order.address}">
                    <div class="info-row">
                        <span class="info-label"><i class="bi bi-person me-1"></i>Người nhận</span>
                        <span class="info-value">${order.address.fullname} — ${order.address.phone}</span>
                    </div>
                    <div class="info-row">
                        <span class="info-label"><i class="bi bi-geo-alt-fill me-1"></i>Địa chỉ</span>
                        <span class="info-value">
                            ${order.address.detail}, ${order.address.district}, ${order.address.province}
                        </span>
                    </div>
                    </c:if>
                    <c:if test="${empty order.address}">
                    <div class="info-row">
                        <span class="info-value" style="color:var(--text-muted);">Chưa có thông tin địa chỉ</span>
                    </div>
                    </c:if>
                </div>
            </div>

            <!-- Payment info -->
            <div class="detail-card">
                <div class="detail-card-title"><i class="bi bi-cash-coin text-primary"></i>Phương thức thanh toán</div>
                <div class="info-block">
                    <div class="info-row">
                        <span class="info-label"><i class="bi bi-cash-coin me-1"></i>Hình thức</span>
                        <span class="info-value">COD — Thanh toán khi nhận hàng</span>
                    </div>
                    <div class="info-row">
                        <span class="info-label"><i class="bi bi-check-circle me-1"></i>Trạng thái</span>
                        <span class="info-value" style="color:#F57F17;font-weight:600;">
                            ${s == 'DELIVERED' ? 'Đã thanh toán' : 'Chưa thanh toán'}
                        </span>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right (4) -->
        <div class="col-lg-4">
            <div class="summary-box">
                <div class="summary-title"><i class="bi bi-receipt me-2"></i>Tóm tắt giá</div>
                <div class="summary-row">
                    <span class="label">Tổng sản phẩm</span>
                    <span><fmt:formatNumber value="${order.totalPrice}" type="number" groupingUsed="true"/>₫</span>
                </div>
                <div class="summary-row">
                    <span class="label">Phí vận chuyển</span>
                    <span style="color:#2E7D32;">Miễn phí</span>
                </div>
                <div class="summary-row total">
                    <span class="label" style="font-weight:700;">Tổng cộng</span>
                    <span class="value">
                        <fmt:formatNumber value="${order.totalPrice}" type="number" groupingUsed="true"/>₫
                    </span>
                </div>

                <%-- Xác nhận đã nhận: chỉ khi SHIPPING --%>
                <c:if test="${s == 'SHIPPING'}">
                <button class="btn-success-outline" data-order-id="${order.id}">
                    <i class="bi bi-bag-check me-1"></i>Đã nhận hàng
                </button>
                </c:if>

                <%-- Hủy đơn: chỉ khi PENDING hoặc CONFIRMED --%>
                <c:if test="${s == 'PENDING' or s == 'CONFIRMED'}">
                <button class="btn btn-outline-danger w-100 mt-2" style="border-radius:10px;font-size:14px;"
                        data-bs-toggle="modal" data-bs-target="#cancelModal">
                    <i class="bi bi-x-circle me-1"></i>Hủy đơn hàng
                </button>
                </c:if>
            </div>
        </div>
    </div>
</div>
</main>

<!-- Modal hủy đơn -->
<div class="modal fade" id="cancelModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered" style="max-width:440px;">
        <div class="modal-content" style="border-radius:16px;border:none;">
            <div class="modal-header border-0 pb-0">
                <h5 class="modal-title fw-700"><i class="bi bi-x-circle text-danger me-2"></i>Hủy đơn hàng</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body pt-2">
                <p style="font-size:14px;color:var(--text-muted);">Vui lòng cho chúng tôi biết lý do bạn muốn hủy đơn hàng này.</p>
                <textarea class="form-control" id="cancelReason" style="border-radius:10px;font-size:14px;"
                          rows="4" placeholder="Nhập lý do hủy..."></textarea>
                <input type="hidden" id="cancelOrderId" value="${order.id}">
            </div>
            <div class="modal-footer border-0 pt-0 gap-2">
                <button type="button" class="btn btn-outline-secondary" style="border-radius:10px;" data-bs-dismiss="modal">Đóng</button>
                <button type="button" class="btn btn-danger" style="border-radius:10px;font-weight:600;"
                        onclick="submitCancel()">Xác nhận hủy</button>
            </div>
        </div>
    </div>
</div>

<script>
function submitCancel() {
    var reason = document.getElementById('cancelReason').value.trim();
    if (!reason) {
        alert('Vui lòng nhập lý do hủy đơn.');
        return;
    }
    var form = document.createElement('form');
    form.method = 'POST';
    form.action = '${pageContext.request.contextPath}/orders/detail';
    var fields = { orderId: '${order.id}', action: 'cancel', cancelReason: reason };
    Object.keys(fields).forEach(function(name) {
        var input = document.createElement('input');
        input.type = 'hidden';
        input.name = name;
        input.value = fields[name];
        form.appendChild(input);
    });
    document.body.appendChild(form);
    form.submit();
}

document.addEventListener('DOMContentLoaded', function() {
    var btnReceived = document.querySelector('.btn-success-outline');
    if (btnReceived) {
        btnReceived.addEventListener('click', function() {
            if (!confirm('Xác nhận bạn đã nhận được hàng?')) return;
            var form = document.createElement('form');
            form.method = 'POST';
            form.action = '${pageContext.request.contextPath}/orders/detail';
            var fields = { orderId: '${order.id}', action: 'confirm_received' };
            Object.keys(fields).forEach(function(name) {
                var input = document.createElement('input');
                input.type = 'hidden';
                input.name = name;
                input.value = fields[name];
                form.appendChild(input);
            });
            document.body.appendChild(form);
            form.submit();
        });
    }
});
</script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
