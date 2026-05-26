<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Giỏ hàng — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/cart.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="page-wrapper">
<div class="container">
    <div class="row g-4">
        <!-- Cart items (col 8) -->
        <div class="col-lg-8">
            <div class="page-heading">
                <i class="bi bi-cart3"></i> Giỏ hàng <span class="count">3</span>
            </div>

            <div class="cart-box">
                <!-- Header -->
                <div class="cart-header">
                    <label>
                        <input type="checkbox" id="checkAll" onchange="toggleAll(this)">
                        Chọn tất cả (3 sản phẩm)
                    </label>
                </div>

                <!-- Item 1 -->
                <div class="cart-item">
                    <div class="cart-item-check"><input type="checkbox" class="item-check" checked></div>
                    <div class="cart-img"><img src="https://placehold.co/80x80/F5F7FA/F37021?text=SP1" alt="SP1"></div>
                    <div class="cart-item-info">
                        <div class="cart-item-name">Điện thoại XYZ Pro Max 256GB — Chip A18 Camera 200MP</div>
                        <div class="cart-item-cat"><i class="bi bi-tag me-1"></i>Điện thoại</div>
                    </div>
                    <div class="cart-unit-price">7.990.000₫</div>
                    <div class="qty-control">
                        <button class="qty-btn-sm minus" onclick="changeCartQty(this,-1)" aria-label="Giảm"><i class="bi bi-dash"></i></button>
                        <input type="number" class="qty-input-sm" value="1" min="1" max="99">
                        <button class="qty-btn-sm plus" onclick="changeCartQty(this,1)" aria-label="Tăng"><i class="bi bi-plus"></i></button>
                    </div>
                    <div class="cart-subtotal">7.990.000₫</div>
                    <button class="btn-delete" title="Xóa" aria-label="Xóa sản phẩm"><i class="bi bi-trash3"></i></button>
                </div>

                <!-- Item 2 -->
                <div class="cart-item">
                    <div class="cart-item-check"><input type="checkbox" class="item-check" checked></div>
                    <div class="cart-img"><img src="https://placehold.co/80x80/E3F2FD/0066B3?text=SP2" alt="SP2"></div>
                    <div class="cart-item-info">
                        <div class="cart-item-name">Laptop ABC UltraBook i7 16GB 512GB SSD</div>
                        <div class="cart-item-cat"><i class="bi bi-tag me-1"></i>Laptop</div>
                    </div>
                    <div class="cart-unit-price">18.500.000₫</div>
                    <div class="qty-control">
                        <button class="qty-btn-sm minus" onclick="changeCartQty(this,-1)" aria-label="Giảm"><i class="bi bi-dash"></i></button>
                        <input type="number" class="qty-input-sm" value="1" min="1" max="99">
                        <button class="qty-btn-sm plus" onclick="changeCartQty(this,1)" aria-label="Tăng"><i class="bi bi-plus"></i></button>
                    </div>
                    <div class="cart-subtotal">18.500.000₫</div>
                    <button class="btn-delete" title="Xóa" aria-label="Xóa sản phẩm"><i class="bi bi-trash3"></i></button>
                </div>

                <!-- Item 3 -->
                <div class="cart-item">
                    <div class="cart-item-check"><input type="checkbox" class="item-check" checked></div>
                    <div class="cart-img"><img src="https://placehold.co/80x80/E8F5E9/2E7D32?text=SP3" alt="SP3"></div>
                    <div class="cart-item-info">
                        <div class="cart-item-name">Tai nghe True Wireless DEF Pro ANC chống ồn</div>
                        <div class="cart-item-cat"><i class="bi bi-tag me-1"></i>Âm thanh</div>
                    </div>
                    <div class="cart-unit-price">1.290.000₫</div>
                    <div class="qty-control">
                        <button class="qty-btn-sm minus" onclick="changeCartQty(this,-1)" aria-label="Giảm"><i class="bi bi-dash"></i></button>
                        <input type="number" class="qty-input-sm" value="2" min="1" max="99">
                        <button class="qty-btn-sm plus" onclick="changeCartQty(this,1)" aria-label="Tăng"><i class="bi bi-plus"></i></button>
                    </div>
                    <div class="cart-subtotal">2.580.000₫</div>
                    <button class="btn-delete" title="Xóa" aria-label="Xóa sản phẩm"><i class="bi bi-trash3"></i></button>
                </div>

                <div class="cart-footer">
                    <a href="${pageContext.request.contextPath}/products" class="btn-continue">
                        <i class="bi bi-arrow-left me-1"></i> Tiếp tục mua sắm
                    </a>
                </div>
            </div>
        </div>

        <!-- Summary (col 4) -->
        <div class="col-lg-4">
            <div class="summary-box">
                <div class="summary-title"><i class="bi bi-receipt me-2"></i>Tóm tắt đơn hàng</div>
                <div class="summary-row"><span class="label">Tạm tính (4 sản phẩm)</span><span class="value">29.070.000₫</span></div>
                <div class="summary-row"><span class="label">Phí vận chuyển</span><span class="value" style="color:#2E7D32;">Miễn phí</span></div>
                <div class="summary-row"><span class="label">Giảm giá</span><span class="value" style="color:var(--primary);">-0₫</span></div>
                <div class="summary-row total"><span class="label">Tổng cộng</span><span class="value">29.070.000₫</span></div>
                <a href="${pageContext.request.contextPath}/checkout" class="btn-checkout">
                    <i class="bi bi-credit-card me-2"></i>Tiến hành thanh toán
                </a>
                <div class="secure-note"><i class="bi bi-shield-lock me-1"></i>Thanh toán an toàn &amp; bảo mật</div>
            </div>
        </div>
    </div>
</div>
</main>

<c:set var="extraJs" value="/assets/js/pages/cart.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
