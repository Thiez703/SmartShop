<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- Sidebar (Desktop) -->
<div class="filter-card">
    <div class="filter-card-title">
        <span><i class="bi bi-funnel-fill me-2 text-primary"></i>Bộ lọc</span>
        <a href="${ctx}/products" style="font-size:12px;color:var(--primary);text-decoration:none;font-weight:500;">Reset</a>
    </div>

    <form method="GET" action="${ctx}/products">
        <%-- Giữ nguyên sort hiện tại khi áp dụng bộ lọc --%>
        <input type="hidden" name="sortBy" value="${sortBy}">

        <!-- Danh mục -->
        <div class="filter-section">
            <div class="filter-section-title">Danh mục</div>
            <label class="filter-check">
                <input type="checkbox" class="cat-filter cat-all" name="categoryId" value=""
                       ${empty selectedCategoryIds ? 'checked' : ''}> Tất cả sản phẩm
            </label>
            <c:forEach var="cat" items="${categories}">
                <label class="filter-check">
                    <input type="checkbox" class="cat-filter" name="categoryId" value="${cat.id}"
                           ${not empty selectedCategoryIds and selectedCategoryIds.contains(cat.id) ? 'checked' : ''}>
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
            <div class="dual-range-wrap">
                <div class="dual-range-track">
                    <div class="dual-range-fill" id="priceRangeFill"></div>
                </div>
                <input type="range" id="minPrice" name="minPrice"
                       min="0" max="2000000" step="50000"
                       value="${not empty minPrice ? minPrice : 0}"
                       oninput="updatePriceLabel()">
                <input type="range" id="maxPrice" name="maxPrice"
                       min="0" max="2000000" step="50000"
                       value="${not empty maxPrice ? maxPrice : 2000000}"
                       oninput="updatePriceLabel()">
            </div>
        </div>

        <!-- Đánh giá -->
        <div class="filter-section">
            <div class="filter-section-title">Đánh giá</div>
            <div class="star-filter-row" data-selected="${not empty minRating ? minRating : ''}">
                <button type="button" class="filter-star-btn" data-val="1"><i class="bi bi-star"></i></button>
                <button type="button" class="filter-star-btn" data-val="2"><i class="bi bi-star"></i></button>
                <button type="button" class="filter-star-btn" data-val="3"><i class="bi bi-star"></i></button>
                <button type="button" class="filter-star-btn" data-val="4"><i class="bi bi-star"></i></button>
                <button type="button" class="filter-star-btn" data-val="5"><i class="bi bi-star"></i></button>
                <span class="filter-star-label">Tất cả</span>
            </div>
            <button type="button" class="filter-star-reset">Tất cả đánh giá</button>
            <%-- Hidden input để form submit minRating --%>
            <input type="hidden" name="minRating" id="minRatingHidden"
                   value="${not empty minRating ? minRating : ''}">
        </div>

        <button type="submit" class="btn w-100 fw-600" id="applyFilterBtn"
                style="background:var(--primary);color:#fff;border-radius:10px;padding:10px;font-size:14px;font-weight:600;border:none;">
            <i class="bi bi-funnel me-1"></i> Áp dụng bộ lọc
        </button>
    </form>
</div>
