<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Sản phẩm — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/product-list.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<%-- Biến tiện ích --%>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="noImg" value="${ctx}/assets/images/no-image.svg"/>

<main class="page-wrapper">
<div class="container">

    <!-- Breadcrumb -->
    <nav class="breadcrumb-wrap" aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${ctx}/"><i class="bi bi-house-door me-1"></i>Trang chủ</a></li>
            <li class="breadcrumb-item active">Sản phẩm</li>
        </ol>
    </nav>

    <div class="row g-4">

        <!-- ====== SIDEBAR (Desktop) ====== -->
        <div class="col-lg-3 d-none d-lg-block">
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
        </div>

        <!-- ====== CONTENT ====== -->
        <div class="col-lg-9">

            <!-- Mobile filter button -->
            <div class="d-lg-none mb-3">
                <button class="btn-filter-mobile" data-bs-toggle="offcanvas" data-bs-target="#filterOffcanvas">
                    <i class="bi bi-funnel-fill me-1"></i> Bộ lọc
                </button>
            </div>

            <!-- Sort bar -->
            <div class="sort-bar">
                <div class="sort-bar-left">
                    Hiển thị <strong>${fn:length(products)}</strong>
                    <c:if test="${totalElements > 0}"> / ${totalElements}</c:if>
                    sản phẩm
                </div>
                <div class="d-flex align-items-center gap-2">
                    <label for="sortSelect" style="font-size:13px;color:var(--text-muted);white-space:nowrap;">Sắp xếp:</label>
                    <select class="sort-select" id="sortSelect">
                        <option value="popular"   ${sortBy == 'popular'   ? 'selected' : ''}>Phổ biến nhất</option>
                        <option value="newest"    ${sortBy == 'newest'    ? 'selected' : ''}>Mới nhất</option>
                        <option value="price_asc" ${sortBy == 'price_asc' ? 'selected' : ''}>Giá tăng dần</option>
                        <option value="price_desc"${sortBy == 'price_desc'? 'selected' : ''}>Giá giảm dần</option>
                        <option value="rating"    ${sortBy == 'rating'    ? 'selected' : ''}>Đánh giá cao nhất</option>
                        <option value="sold"      ${sortBy == 'sold'      ? 'selected' : ''}>Bán chạy nhất</option>
                    </select>
                </div>
            </div>

            <!-- Product Grid -->
            <div class="products-grid-wrap">
                <div class="row g-3">

                    <c:choose>
                        <%-- Có sản phẩm từ servlet --%>
                        <c:when test="${not empty products}">
                            <c:forEach var="product" items="${products}">
                                <div class="col-6 col-md-4">
                                    <div class="product-card"
                                         onclick="location.href='${ctx}/product?id=${product.id}'">
                                        <div class="product-img-wrap">
                                            <c:choose>
                                                <c:when test="${not empty product.images}">
                                                    <img src="${ctx}${product.images[0].imageUrl}"
                                                         alt="${product.name}" loading="lazy"
                                                         onerror="this.onerror=null;this.src='${noImg}'">
                                                </c:when>
                                                <c:otherwise>
                                                    <img src="${noImg}" alt="${product.name}" loading="lazy">
                                                </c:otherwise>
                                            </c:choose>
                                            <span class="badge-new">Mới</span>
                                            <button class="btn-wishlist" onclick="event.stopPropagation()" aria-label="Yêu thích">
                                                <i class="bi bi-heart"></i>
                                            </button>
                                            <c:choose>
                                                <c:when test="${empty sessionScope.sessionUser}">
                                                    <c:url var="loginUrl" value="/login">
                                                        <c:param name="redirect" value="/product?id=${product.id}"/>
                                                    </c:url>
                                                    <a href="${loginUrl}" class="btn-add-cart" onclick="event.stopPropagation()">
                                                        <i class="bi bi-cart-plus me-1"></i> Thêm vào giỏ
                                                    </a>
                                                </c:when>
                                                <c:otherwise>
                                                    <form method="post" action="${ctx}/cart"
                                                          style="display:contents" onclick="event.stopPropagation()">
                                                        <input type="hidden" name="action" value="add">
                                                        <input type="hidden" name="productId" value="${product.id}">
                                                        <input type="hidden" name="quantity" value="1">
                                                        <button type="submit" class="btn-add-cart">
                                                            <i class="bi bi-cart-plus me-1"></i> Thêm vào giỏ
                                                        </button>
                                                    </form>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                        <div class="product-info">
                                            <span class="product-category">
                                                ${not empty product.category ? product.category.name : 'Sản phẩm'}
                                            </span>
                                            <div class="product-name">${product.name}</div>
                                            <div class="product-rating">
                                                <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                                                <i class="bi bi-star-half"></i>
                                                <span>(0)</span>
                                            </div>
                                            <div class="product-price-wrap">
                                                <span class="price-sale">
                                                    <fmt:formatNumber value="${product.price}" type="number" groupingUsed="true"/>₫
                                                </span>
                                                <c:if test="${product.active}">
                                                    <span class="tag-freeship">Freeship</span>
                                                </c:if>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:when>
                        <%-- Không có sản phẩm --%>
                        <c:otherwise>
                            <div class="col-12 text-center py-5">
                                <i class="bi bi-search" style="font-size:48px;color:var(--text-muted);"></i>
                                <p class="mt-3" style="color:var(--text-muted);font-size:15px;">Không tìm thấy sản phẩm phù hợp.</p>
                                <a href="${ctx}/products" class="btn btn-outline-primary btn-sm" style="border-radius:20px;">
                                    Xem tất cả sản phẩm
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>

                </div>
            </div>

            <!-- Pagination -->
            <c:if test="${totalPages > 1}">
            <div class="paging">
                <button class="page-btn ${currentPage <= 1 ? 'disabled' : ''}"
                        onclick="goPage(1)">|&lt;</button>
                <button class="page-btn ${currentPage <= 1 ? 'disabled' : ''}"
                        onclick="goPage(${currentPage - 1})">&lt;</button>

                <c:forEach begin="1" end="${totalPages}" var="p">
                    <c:choose>
                        <c:when test="${p == currentPage}">
                            <button class="page-btn active">${p}</button>
                        </c:when>
                        <c:when test="${p == 1 or p == totalPages
                                        or (p >= currentPage - 2 and p <= currentPage + 2)}">
                            <button class="page-btn" onclick="goPage(${p})">${p}</button>
                        </c:when>
                        <c:when test="${(p == currentPage - 3 and currentPage > 4)
                                        or (p == currentPage + 3 and currentPage < totalPages - 3)}">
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

        </div><!-- /col-lg-9 -->
    </div><!-- /row -->
</div><!-- /container -->
</main>

<!-- ====== OFFCANVAS FILTER (Mobile) ====== -->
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

<%-- goPage: chuyển trang, giữ nguyên các query param hiện tại --%>
<script>
if (typeof goPage === 'undefined') {
    function goPage(p) {
        var url = new URL(window.location.href);
        url.searchParams.set('page', p);
        window.location.href = url.toString();
    }
}

function fmtPrice(val) {
    return parseInt(val).toLocaleString('vi-VN') + ' ₫';
}
function updatePriceLabel() {
    var min = document.getElementById('minPrice');
    var max = document.getElementById('maxPrice');
    if (!min || !max) return;
    if (parseInt(min.value) > parseInt(max.value)) max.value = min.value;
    document.getElementById('priceLabel').textContent =
        fmtPrice(min.value) + ' — ' + fmtPrice(max.value);
}
function updatePriceLabelMobile() {
    var min = document.getElementById('minPriceMobile');
    var max = document.getElementById('maxPriceMobile');
    if (!min || !max) return;
    if (parseInt(min.value) > parseInt(max.value)) max.value = min.value;
    document.getElementById('priceLabelMobile').textContent =
        fmtPrice(min.value) + ' — ' + fmtPrice(max.value);
}
document.addEventListener('DOMContentLoaded', function() {
    updatePriceLabel();
    updatePriceLabelMobile();
});
</script>

<c:set var="extraJs" value="/assets/js/pages/product-list.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
