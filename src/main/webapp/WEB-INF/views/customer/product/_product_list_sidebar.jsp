<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- Sidebar (Desktop) -->
<div class="filter-card">
    <div class="filter-card-title">
        <span><i class="bi bi-funnel-fill me-2 text-primary"></i>Bộ lọc</span>
        <a href="${ctx}/products" style="font-size:12px;color:var(--primary);text-decoration:none;font-weight:500;">Reset</a>
    </div>

    <!-- Danh mục -->
    <div class="filter-section">
        <div class="filter-section-title">Danh mục</div>
        <label class="filter-check">
            <input type="checkbox" class="cat-filter" value=""
                   ${empty selectedCategoryId ? 'checked' : ''}> Tất cả sản phẩm
        </label>
        <c:forEach var="cat" items="${categories}">
            <label class="filter-check">
                <input type="checkbox" class="cat-filter" value="${cat.id}"
                       ${cat.id == selectedCategoryId ? 'checked' : ''}>
                <i class="bi ${cat.icon} me-1" style="font-size: 14px; opacity: 0.7;"></i> ${cat.name}
            </label>
        </c:forEach>
    </div>

    <!-- Giá -->
    <div class="filter-section">
        <div class="filter-section-title">Khoảng giá</div>
        <div class="price-range-label">
            <span id="priceLabel">Đang tải...</span>
        </div>
        <input type="range" id="minPrice" class="w-100 price-slider"
               min="0" max="10000000" step="100000"
               value="${not empty minPrice ? minPrice : 0}"
               oninput="updatePriceLabel()">
        <input type="range" id="maxPrice" class="w-100 price-slider"
               min="0" max="10000000" step="100000"
               value="${not empty maxPrice ? maxPrice : 10000000}"
               oninput="updatePriceLabel()">
    </div>

    <!-- Đánh giá -->
    <div class="filter-section">
        <div class="filter-section-title">Đánh giá</div>
        <div class="star-filter">
            <div class="star-option ${empty minRating or minRating == 5 ? 'active' : ''}" data-rating="5">
                <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                <span>5 sao</span>
            </div>
            <div class="star-option ${minRating == 4 ? 'active' : ''}" data-rating="4">
                <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star"></i>
                <span>4 sao trở lên</span>
            </div>
            <div class="star-option ${minRating == 3 ? 'active' : ''}" data-rating="3">
                <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star"></i><i class="bi bi-star"></i>
                <span>3 sao trở lên</span>
            </div>
        </div>
    </div>

    <button class="btn w-100 fw-600" id="applyFilterBtn"
            style="background:var(--primary);color:#fff;border-radius:10px;padding:10px;font-size:14px;font-weight:600;border:none;">
        <i class="bi bi-funnel me-1"></i> Áp dụng bộ lọc
    </button>
</div>