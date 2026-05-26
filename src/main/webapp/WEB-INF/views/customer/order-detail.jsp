<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Chi tiết đơn hàng — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/order-detail.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="page-wrapper">
<div class="container">
    <!-- Heading -->
    <div class="d-flex align-items-center justify-content-between flex-wrap gap-3 mb-4">
        <div>
            <div class="page-heading">
                <i class="bi bi-receipt"></i> Chi tiết đơn hàng
                <span style="font-size:14px;font-weight:500;color:var(--text-muted);">#SS-2025051003</span>
            </div>
            <div style="font-size:13px;color:var(--text-muted);">Đặt ngày 10/05/2025, 09:30</div>
        </div>
        <span class="order-status-badge badge-shipping"><i class="bi bi-truck"></i>Đang giao hàng</span>
    </div>

    <!-- Progress Stepper -->
    <div class="progress-stepper">
        <div class="stepper-wrap">
            <div class="stepper-step done">
                <div class="step-circle"><i class="bi bi-bag-plus"></i></div>
                <div class="step-label">Đặt hàng</div>
                <div class="step-time">10/05 09:30</div>
            </div>
            <div class="stepper-step done">
                <div class="step-circle"><i class="bi bi-check-circle"></i></div>
                <div class="step-label">Xác nhận</div>
                <div class="step-time">10/05 10:15</div>
            </div>
            <div class="stepper-step active">
                <div class="step-circle"><i class="bi bi-truck"></i></div>
                <div class="step-label">Đang giao</div>
                <div class="step-time">11/05 08:00</div>
            </div>
            <div class="stepper-step">
                <div class="step-circle"><i class="bi bi-house-check"></i></div>
                <div class="step-label">Đã giao</div>
                <div class="step-time">Dự kiến 13/05</div>
            </div>
        </div>
    </div>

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
                            <tr>
                                <td><div class="prod-cell"><div class="prod-thumb"><img src="https://placehold.co/52x52/FFF3E0/F37021?text=SP" alt="SP"></div><div class="prod-name">Laptop ABC UltraBook i7 16GB 512GB SSD</div></div></td>
                                <td>18.500.000₫</td>
                                <td>1</td>
                                <td class="text-primary-custom">18.500.000₫</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Delivery info -->
            <div class="detail-card">
                <div class="detail-card-title"><i class="bi bi-geo-alt-fill text-primary"></i>Thông tin giao hàng</div>
                <div class="info-block">
                    <div class="info-row">
                        <span class="info-label"><i class="bi bi-person me-1"></i>Người nhận</span>
                        <span class="info-value">Nguyễn Văn An — 0912 345 678</span>
                    </div>
                    <div class="info-row">
                        <span class="info-label"><i class="bi bi-geo-alt-fill me-1"></i>Địa chỉ</span>
                        <span class="info-value">17 Duy Tân, Cầu Giấy, Hà Nội</span>
                    </div>
                    <div class="info-row">
                        <span class="info-label"><i class="bi bi-chat-dots me-1"></i>Ghi chú</span>
                        <span class="info-value" style="color:var(--text-muted);">Giao giờ hành chính, gọi trước 30 phút</span>
                    </div>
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
                        <span class="info-value" style="color:#F57F17;font-weight:600;">Chưa thanh toán</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right (4) -->
        <div class="col-lg-4">
            <div class="summary-box">
                <div class="summary-title"><i class="bi bi-receipt me-2"></i>Tóm tắt giá</div>
                <div class="summary-row"><span class="label">Tạm tính</span><span>18.500.000₫</span></div>
                <div class="summary-row"><span class="label">Phí vận chuyển</span><span style="color:#2E7D32;">Miễn phí</span></div>
                <div class="summary-row"><span class="label">Giảm giá</span><span>-0₫</span></div>
                <div class="summary-row total"><span class="label" style="font-weight:700;">Tổng cộng</span><span class="value">18.500.000₫</span></div>

                <!-- Nhận hàng button (visible khi SHIPPING) -->
                <button class="btn-success-outline">
                    <i class="bi bi-bag-check me-1"></i>Đã nhận hàng
                </button>

                <!-- Đánh giá button -->
                <a href="${pageContext.request.contextPath}/review?orderId=3" class="btn-review">
                    <i class="bi bi-star me-1"></i>Đánh giá sản phẩm
                </a>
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
                <textarea class="form-control" style="border-radius:10px;font-size:14px;" rows="4" placeholder="Nhập lý do hủy..."></textarea>
            </div>
            <div class="modal-footer border-0 pt-0 gap-2">
                <button type="button" class="btn btn-outline-secondary" style="border-radius:10px;" data-bs-dismiss="modal">Đóng</button>
                <button type="button" class="btn btn-danger" style="border-radius:10px;font-weight:600;">Xác nhận hủy</button>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
