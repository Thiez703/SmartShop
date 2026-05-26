<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Thanh toán — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/checkout.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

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

    <div class="row g-4">
        <!-- Left col (7) -->
        <div class="col-lg-7">

            <!-- Địa chỉ giao hàng -->
            <div class="checkout-section">
                <div class="checkout-section-title">
                    <i class="bi bi-geo-alt-fill text-primary"></i> Địa chỉ giao hàng
                </div>
                <label class="addr-option selected">
                    <input type="radio" name="address" value="1" checked>
                    <div class="addr-option-content">
                        <div class="addr-name">Nguyễn Văn An <span class="badge-default">Mặc định</span></div>
                        <div class="addr-detail"><i class="bi bi-telephone me-1"></i>0912 345 678</div>
                        <div class="addr-detail"><i class="bi bi-geo-alt me-1"></i>17 Duy Tân, Cầu Giấy, Hà Nội</div>
                    </div>
                </label>
                <label class="addr-option">
                    <input type="radio" name="address" value="2">
                    <div class="addr-option-content">
                        <div class="addr-name">Nguyễn Văn An</div>
                        <div class="addr-detail"><i class="bi bi-telephone me-1"></i>0987 654 321</div>
                        <div class="addr-detail"><i class="bi bi-geo-alt me-1"></i>123 Nguyễn Trãi, Thanh Xuân, Hà Nội</div>
                    </div>
                </label>
                <button class="add-addr-toggle" onclick="toggleAddAddr()">
                    <i class="bi bi-plus-circle me-1"></i> Thêm địa chỉ mới
                </button>
                <div class="add-addr-form" id="addAddrForm">
                    <div class="row g-2">
                        <div class="col-md-6">
                            <label class="form-label-sm">Họ và tên</label>
                            <input type="text" class="form-input" placeholder="Nhập họ và tên">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label-sm">Số điện thoại</label>
                            <input type="tel" class="form-input" placeholder="Nhập SĐT">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label-sm">Tỉnh / Thành phố</label>
                            <select class="form-input"><option>Hà Nội</option><option>TP. Hồ Chí Minh</option><option>Đà Nẵng</option></select>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label-sm">Quận / Huyện</label>
                            <input type="text" class="form-input" placeholder="Nhập quận/huyện">
                        </div>
                        <div class="col-12">
                            <label class="form-label-sm">Địa chỉ chi tiết</label>
                            <input type="text" class="form-input" placeholder="Số nhà, tên đường, phường...">
                        </div>
                    </div>
                    <div class="mt-2 d-flex gap-2">
                        <button class="btn btn-sm" style="background:var(--primary);color:#fff;border-radius:8px;padding:7px 16px;font-size:13px;border:none;font-weight:600;">Lưu địa chỉ</button>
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
                <textarea class="note-textarea" placeholder="Ghi chú cho người giao hàng (không bắt buộc)..."></textarea>
            </div>
        </div>

        <!-- Right col (5) -->
        <div class="col-lg-5">
            <div class="summary-box">
                <div class="summary-title"><i class="bi bi-bag me-2"></i>Sản phẩm đặt hàng</div>
                <div class="order-item">
                    <div class="order-item-img"><img src="https://placehold.co/50x50/F5F7FA/F37021?text=1" alt="SP1"></div>
                    <div class="flex-grow-1">
                        <div class="order-item-name">Điện thoại XYZ Pro Max 256GB</div>
                        <div class="order-item-qty">x1</div>
                    </div>
                    <div class="order-item-price">7.990.000₫</div>
                </div>
                <div class="order-item">
                    <div class="order-item-img"><img src="https://placehold.co/50x50/E3F2FD/0066B3?text=2" alt="SP2"></div>
                    <div class="flex-grow-1">
                        <div class="order-item-name">Laptop ABC UltraBook i7 16GB</div>
                        <div class="order-item-qty">x1</div>
                    </div>
                    <div class="order-item-price">18.500.000₫</div>
                </div>
                <div class="order-item">
                    <div class="order-item-img"><img src="https://placehold.co/50x50/E8F5E9/2E7D32?text=3" alt="SP3"></div>
                    <div class="flex-grow-1">
                        <div class="order-item-name">Tai nghe True Wireless DEF Pro</div>
                        <div class="order-item-qty">x2</div>
                    </div>
                    <div class="order-item-price">2.580.000₫</div>
                </div>
                <hr>
                <div class="summary-row"><span class="label">Tạm tính</span><span>29.070.000₫</span></div>
                <div class="summary-row"><span class="label">Phí vận chuyển</span><span style="color:#2E7D32;">Miễn phí</span></div>
                <div class="summary-row total"><span class="label" style="font-weight:700;">Tổng cộng</span><span class="value">29.070.000₫</span></div>
                <a href="${pageContext.request.contextPath}/order-success" class="btn-order">
                    <i class="bi bi-bag-check me-2"></i>Đặt hàng
                </a>
            </div>
        </div>
    </div>
</div>
</main>

<c:set var="extraJs" value="/assets/js/pages/checkout.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
