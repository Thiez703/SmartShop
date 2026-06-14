<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- OFFCANVAS FILTER (Mobile) -->
<div class="offcanvas offcanvas-start offcanvas-filter" tabindex="-1" id="filterOffcanvas" aria-labelledby="filterOffcanvasLabel">
    <div class="offcanvas-header border-bottom">
        <h5 class="offcanvas-title" id="filterOffcanvasLabel"><i class="bi bi-funnel-fill me-2 text-primary"></i>Bộ lọc</h5>
        <button type="button" class="btn-close" data-bs-dismiss="offcanvas" aria-label="Close"></button>
    </div>
    <div class="offcanvas-body p-0">
        <div class="filter-card">
            <div class="filter-section">
                <div class="filter-section-title">Danh mục</div>
                <label class="filter-check">
                    <input type="checkbox" class="cat-filter-m" value=""
                           ${empty selectedCategoryId ? 'checked' : ''}> Tất cả sản phẩm
                </label>
                <c:forEach var="cat" items="${categories}">
                    <label class="filter-check">
                        <input type="checkbox" class="cat-filter-m" value="${cat.id}"
                               ${cat.id == selectedCategoryId ? 'checked' : ''}>
                        <i class="bi ${cat.icon} me-1" style="font-size: 14px; opacity: 0.7;"></i> ${cat.name}
                    </label>
                </c:forEach>
            </div>
            <div class="filter-section">
                <div class="filter-section-title">Khoảng giá</div>
                <div class="price-range-label">
                    <span id="priceLabelMobile">Đang tải...</span>
                </div>
                <input type="range" id="minPriceMobile" class="w-100 price-slider"
                       min="0" max="10000000" step="100000"
                       value="${not empty minPrice ? minPrice : 0}"
                       oninput="updatePriceLabelMobile()">
                <input type="range" id="maxPriceMobile" class="w-100 price-slider"
                       min="0" max="10000000" step="100000"
                       value="${not empty maxPrice ? maxPrice : 10000000}"
                       oninput="updatePriceLabelMobile()">
            </div>
            <div class="filter-section">
                <div class="filter-section-title">Đánh giá</div>
                <div class="star-filter">
                    <div class="star-option ${empty minRating or minRating == 5 ? 'active' : ''}" data-rating="5">
                        <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                        <span>5 sao</span>
                    </div>
                    <div class="star-option ${minRating == 4 ? 'active' : ''}" data-rating="4">
                        <i class="bi bi-star-fill"></i>
                        <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star"></i>
                        <span>4 sao trở lên</span>
                    </div>
                </div>
            </div>
            <button class="btn w-100" id="applyFilterBtnMobile"
                    style="background:var(--primary);color:#fff;border-radius:10px;padding:10px;font-size:14px;font-weight:600;border:none;">
                <i class="bi bi-funnel me-1"></i> Áp dụng bộ lọc
            </button>
        </div>
    </div>
</div>