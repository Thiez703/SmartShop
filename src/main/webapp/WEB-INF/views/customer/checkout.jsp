<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Thanh toán — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/checkout.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<c:set var="ctx"   value="${pageContext.request.contextPath}"/>
<c:set var="noImg" value="${ctx}/assets/images/no-image.svg"/>

<main class="page-wrapper">
<div class="container">

    <!-- Stepper -->
    <div class="stepper">
        <div class="step active">
            <div class="step-icon"><i class="bi bi-geo-alt-fill"></i></div>
            <div class="step-label">Địa chỉ</div>
        </div>
        <div class="step-line"></div>
        <div class="step">
            <div class="step-icon"><i class="bi bi-clipboard-check"></i></div>
            <div class="step-label">Xác nhận</div>
        </div>
        <div class="step-line"></div>
        <div class="step">
            <div class="step-icon"><i class="bi bi-bag-check-fill"></i></div>
            <div class="step-label">Hoàn tất</div>
        </div>
    </div>

    <c:if test="${not empty errorMsg}">
    <div class="alert alert-danger" style="border-radius:12px;font-size:14px;margin-bottom:16px;">
        <i class="bi bi-exclamation-circle me-2"></i>${errorMsg}
    </div>
    </c:if>

    <form id="checkoutForm" method="post" action="${ctx}/checkout">
    <div class="row g-4">
        <!-- Left col (7) -->
        <div class="col-lg-7">

            <!-- Địa chỉ giao hàng -->
            <div class="checkout-section">
                <div class="checkout-section-title">
                    <i class="bi bi-geo-alt-fill text-primary"></i> Địa chỉ giao hàng
                </div>

                <c:choose>
                    <c:when test="${not empty addresses}">
                        <c:forEach var="addr" items="${addresses}">
                        <label class="addr-option ${addr['default'] ? 'selected' : ''}">
                            <input type="radio" name="addressId" value="${addr.id}"
                                   ${addr['default'] ? 'checked' : ''}>
                            <div class="addr-option-content">
                                <div class="addr-name">
                                    ${addr.fullname}
                                    <c:if test="${addr['default']}">
                                        <span class="badge-default">Mặc định</span>
                                    </c:if>
                                </div>
                                <div class="addr-detail"><i class="bi bi-telephone me-1"></i>${addr.phone}</div>
                                <div class="addr-detail">
                                    <i class="bi bi-geo-alt me-1"></i>
                                    ${addr.detail}, ${addr.district}, ${addr.province}
                                </div>
                            </div>
                        </label>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <p style="font-size:13px;color:var(--text-muted);">
                            Bạn chưa có địa chỉ giao hàng. Vui lòng thêm địa chỉ bên dưới.
                        </p>
                    </c:otherwise>
                </c:choose>

                <button class="add-addr-toggle" onclick="toggleAddAddr()">
                    <i class="bi bi-plus-circle me-1"></i> Thêm địa chỉ mới
                </button>
                <div class="add-addr-form" id="addAddrForm">
                    <div class="row g-2">
                        <div class="col-md-6">
                            <label class="form-label-sm">Họ và tên</label>
                            <input type="text" name="newFullname" class="form-input" placeholder="Nhập họ và tên">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label-sm">Số điện thoại</label>
                            <input type="tel" name="newPhone" class="form-input" placeholder="Nhập SĐT">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label-sm">Tỉnh / Thành phố</label>
                            <input type="text" name="newProvince" class="form-input" placeholder="Nhập tỉnh/thành phố">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label-sm">Quận / Huyện</label>
                            <input type="text" name="newDistrict" class="form-input" placeholder="Nhập quận/huyện">
                        </div>
                        <div class="col-12">
                            <label class="form-label-sm">Địa chỉ chi tiết</label>
                            <input type="text" name="newDetail" class="form-input" placeholder="Số nhà, tên đường, phường...">
                        </div>
                    </div>
                    <div class="mt-2 d-flex gap-2">
                        <button type="button" class="btn btn-sm" style="background:var(--primary);color:#fff;border-radius:8px;padding:7px 16px;font-size:13px;border:none;font-weight:600;">Lưu địa chỉ</button>
                        <button class="btn btn-sm btn-outline-secondary" style="border-radius:8px;font-size:13px;" onclick="toggleAddAddr()">Hủy</button>
                    </div>
                </div>
            </div>

            <!-- Phương thức thanh toán -->
            <div class="checkout-section">
                <div class="checkout-section-title">
                    <i class="bi bi-credit-card text-primary"></i> Phương thức thanh toán
                </div>
                <label class="payment-option selected">
                    <input type="radio" name="payment" value="cod" checked>
                    <div>
                        <div class="payment-option-label"><i class="bi bi-cash-coin me-2 text-success"></i>Thanh toán khi nhận hàng (COD)</div>
                        <div class="payment-option-desc">Bạn chỉ phải trả tiền khi nhận được hàng</div>
                    </div>
                </label>
            </div>

            <!-- Ghi chú -->
            <div class="checkout-section">
                <div class="checkout-section-title">
                    <i class="bi bi-pencil-square text-primary"></i> Ghi chú đơn hàng
                </div>
                <textarea class="note-textarea" name="note" placeholder="Ghi chú cho người giao hàng (không bắt buộc)..."></textarea>
            </div>
        </div>

        <!-- Right col (5) — chỉ hiện khi có sản phẩm -->
        <c:if test="${not empty cartItems}">
        <div class="col-lg-5">
            <div class="summary-box">
                <div class="summary-title"><i class="bi bi-bag me-2"></i>Sản phẩm đặt hàng</div>

                <c:forEach var="item" items="${cartItems}">
                <div class="order-item">
                    <div class="order-item-img">
                        <c:choose>
                            <c:when test="${not empty item.product.images}">
                                <img src="${pageContext.request.contextPath}${item.product.images[0].imageUrl}" alt="${item.product.name}"
                                     onerror="this.onerror=null;this.src='${noImg}'">
                            </c:when>
                            <c:otherwise>
                                <img src="${noImg}" alt="${item.product.name}">
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="flex-grow-1">
                        <div class="order-item-name">${item.product.name}</div>
                        <div class="order-item-qty">x${item.quantity}</div>
                    </div>
                    <div class="order-item-price">
                        <fmt:formatNumber value="${item.product.price * item.quantity}"
                                          type="number" groupingUsed="true"/>₫
                    </div>
                </div>
                </c:forEach>

                <hr>
                <div class="summary-row">
                    <span class="label">Tạm tính</span>
                    <span><fmt:formatNumber value="${cartTotal}" type="number" groupingUsed="true"/>₫</span>
                </div>
                <div class="summary-row">
                    <span class="label">Phí vận chuyển</span>
                    <span style="color:#2E7D32;">Miễn phí</span>
                </div>
                <div class="summary-row total">
                    <span class="label" style="font-weight:700;">Tổng cộng</span>
                    <span class="value">
                        <fmt:formatNumber value="${cartTotal}" type="number" groupingUsed="true"/>₫
                    </span>
                </div>
                <button class="btn-order" onclick="submitOrder()">
                    <i class="bi bi-bag-check me-2"></i>Đặt hàng
                </button>
            </div>
        </div>
        </c:if>
    </div>
    </form>
</div>
</main>

<c:set var="extraJs" value="/assets/js/pages/checkout.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
