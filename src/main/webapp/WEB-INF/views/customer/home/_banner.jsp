<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<section class="hero-slider" aria-label="Banner trang chủ">
    <div class="slide slide-1">
        <div class="slide-content">
            <h1 class="slide-title">Mua sắm<br>thông minh</h1>
            <p class="slide-sub">Hàng ngàn sản phẩm — Giao hàng tận nơi</p>
            <a href="${pageContext.request.contextPath}/products" class="slide-cta slide-cta-primary">
                Khám phá ngay →
            </a>
        </div>
        <div class="slide-visual" aria-hidden="true">
            <div class="slide-visual-main">
                <i class="bi bi-bag-heart-fill"></i>
            </div>
            <div class="slide-dot slide-dot-1"><i class="bi bi-star-fill"></i></div>
            <div class="slide-dot slide-dot-2"></div>
            <div class="slide-dot slide-dot-3"></div>
            <div class="slide-dot slide-dot-4"></div>
        </div>
    </div>

    <div class="slide slide-2">
        <div class="slide-content">
            <h1 class="slide-title">Ưu đãi<br>hôm nay</h1>
            <p class="slide-sub">Giảm đến <strong>50%</strong> — Số lượng có hạn!</p>
            <a href="${pageContext.request.contextPath}/products?filter=sale" class="slide-cta slide-cta-white">
                Mua ngay →
            </a>
        </div>
        <div class="slide-visual" aria-hidden="true">
            <div class="slide-visual-main sale-text">
                <span class="sale-percent">50%</span>
                <span class="sale-label">OFF</span>
            </div>
            <div class="slide-dot slide-dot-1"><i class="bi bi-lightning-charge-fill"></i></div>
            <div class="slide-dot slide-dot-2"></div>
            <div class="slide-dot slide-dot-3"></div>
            <div class="slide-dot slide-dot-4"></div>
        </div>
    </div>

    <div class="slide slide-3">
        <div class="slide-content">
            <h1 class="slide-title">Freeship<br>toàn quốc</h1>
            <p class="slide-sub">Miễn phí giao hàng — Đơn hàng từ 150.000 ₫</p>
            <a href="${pageContext.request.contextPath}/products" class="slide-cta slide-cta-primary">
                Mua sắm ngay →
            </a>
        </div>
        <div class="slide-visual" aria-hidden="true">
            <div class="slide-visual-main">
                <i class="bi bi-truck-front-fill"></i>
            </div>
            <div class="slide-dot slide-dot-1"><i class="bi bi-geo-alt-fill"></i></div>
            <div class="slide-dot slide-dot-2"></div>
            <div class="slide-dot slide-dot-3"></div>
            <div class="slide-dot slide-dot-4"></div>
        </div>
    </div>

    <button class="slider-btn slider-prev" aria-label="Slide trước">&#8249;</button>
    <button class="slider-btn slider-next" aria-label="Slide tiếp">&#8250;</button>
    <div class="slider-dots" role="tablist">
        <button class="dot" role="tab" aria-label="Slide 1"></button>
        <button class="dot" role="tab" aria-label="Slide 2"></button>
        <button class="dot" role="tab" aria-label="Slide 3"></button>
    </div>
</section>
