<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Sản phẩm — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/product-list.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="page-wrapper">
<div class="container">

    <!-- Breadcrumb -->
    <nav class="breadcrumb-wrap" aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/"><i class="bi bi-house-door me-1"></i>Trang chủ</a></li>
            <li class="breadcrumb-item active">Sản phẩm</li>
        </ol>
    </nav>

    <div class="row g-4">

        <!-- ====== SIDEBAR (Desktop) ====== -->
        <div class="col-lg-3 d-none d-lg-block">
            <div class="filter-card">
                <div class="filter-card-title">
                    <span><i class="bi bi-funnel-fill me-2 text-primary"></i>Bộ lọc</span>
                    <a href="${pageContext.request.contextPath}/products" style="font-size:12px;color:var(--primary);text-decoration:none;font-weight:500;">Reset</a>
                </div>

                <!-- Danh mục -->
                <div class="filter-section">
                    <div class="filter-section-title">Danh mục</div>
                    <label class="filter-check"><input type="checkbox" checked> Tất cả sản phẩm</label>
                    <label class="filter-check"><input type="checkbox"> <i class="bi bi-phone me-1 text-secondary"></i>Điện thoại <span class="ms-auto text-muted" style="font-size:12px;">(48)</span></label>
                    <label class="filter-check"><input type="checkbox"> <i class="bi bi-laptop me-1 text-secondary"></i>Laptop <span class="ms-auto text-muted" style="font-size:12px;">(32)</span></label>
                    <label class="filter-check"><input type="checkbox"> <i class="bi bi-headphones me-1 text-secondary"></i>Âm thanh <span class="ms-auto text-muted" style="font-size:12px;">(25)</span></label>
                    <label class="filter-check"><input type="checkbox"> <i class="bi bi-handbag me-1 text-secondary"></i>Thời trang <span class="ms-auto text-muted" style="font-size:12px;">(61)</span></label>
                    <label class="filter-check"><input type="checkbox"> <i class="bi bi-house me-1 text-secondary"></i>Nhà cửa <span class="ms-auto text-muted" style="font-size:12px;">(40)</span></label>
                    <label class="filter-check"><input type="checkbox"> <i class="bi bi-book me-1 text-secondary"></i>Sách <span class="ms-auto text-muted" style="font-size:12px;">(57)</span></label>
                </div>

                <!-- Giá -->
                <div class="filter-section">
                    <div class="filter-section-title">Khoảng giá</div>
                    <div class="price-inputs">
                        <input type="number" placeholder="Từ" min="0">
                        <span class="price-sep">—</span>
                        <input type="number" placeholder="Đến" min="0">
                    </div>
                    <button class="btn btn-outline-secondary btn-sm w-100" style="border-radius:8px;font-size:13px;">Áp dụng</button>
                </div>

                <!-- Đánh giá -->
                <div class="filter-section">
                    <div class="filter-section-title">Đánh giá</div>
                    <div class="star-filter">
                        <div class="star-option active">
                            <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                            <span>5 sao</span>
                        </div>
                        <div class="star-option">
                            <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star"></i>
                            <span>4 sao trở lên</span>
                        </div>
                        <div class="star-option">
                            <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star"></i><i class="bi bi-star"></i>
                            <span>3 sao trở lên</span>
                        </div>
                    </div>
                </div>

                <button class="btn w-100 fw-600" style="background:var(--primary);color:#fff;border-radius:10px;padding:10px;font-size:14px;font-weight:600;border:none;">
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
                <div class="sort-bar-left">Hiển thị <strong>12</strong> / 263 sản phẩm</div>
                <div class="d-flex align-items-center gap-2">
                    <label for="sortSelect" style="font-size:13px;color:var(--text-muted);white-space:nowrap;">Sắp xếp:</label>
                    <select class="sort-select" id="sortSelect">
                        <option>Phổ biến nhất</option>
                        <option>Mới nhất</option>
                        <option>Giá tăng dần</option>
                        <option>Giá giảm dần</option>
                        <option>Đánh giá cao nhất</option>
                        <option>Bán chạy nhất</option>
                    </select>
                </div>
            </div>

            <!-- Product Grid (12 cards tĩnh) -->
            <div class="products-grid-wrap">
                <div class="row g-3">

                    <c:forEach begin="1" end="12" var="i">
                    <div class="col-6 col-md-4">
                        <div class="product-card" onclick="location.href='${pageContext.request.contextPath}/product?id=${i}'">
                            <div class="product-img-wrap">
                                <img src="https://placehold.co/300x300/F5F7FA/BDBDBD?text=SP+${i}" alt="Sản phẩm ${i}" loading="lazy">
                                <c:if test="${i <= 4}"><span class="badge-new">Mới</span></c:if>
                                <button class="btn-wishlist" onclick="event.stopPropagation()" aria-label="Yêu thích"><i class="bi bi-heart"></i></button>
                                <button class="btn-add-cart" data-id="${i}" data-name="Sản phẩm ${i}" onclick="event.stopPropagation()">
                                    <i class="bi bi-cart-plus me-1"></i> Thêm vào giỏ
                                </button>
                            </div>
                            <div class="product-info">
                                <span class="product-category">Điện thoại</span>
                                <div class="product-name">Sản phẩm mẫu số ${i} — Chất lượng cao cấp</div>
                                <div class="product-rating">
                                    <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-half"></i>
                                    <span>(${i * 12 + 8})</span>
                                </div>
                                <div class="product-price-wrap">
                                    <span class="price-sale">${i * 199000}₫</span>
                                    <span class="price-original">${i * 299000}₫</span>
                                    <c:if test="${i % 3 == 0}"><span class="tag-freeship">Freeship</span></c:if>
                                </div>
                            </div>
                        </div>
                    </div>
                    </c:forEach>

                </div>
            </div>

            <!-- Pagination -->
            <div class="paging">
                <button class="page-btn disabled">|&lt;</button>
                <button class="page-btn disabled">&lt;</button>
                <button class="page-btn active">1</button>
                <button class="page-btn">2</button>
                <button class="page-btn">3</button>
                <span class="page-btn" style="pointer-events:none;border:none;">…</span>
                <button class="page-btn">22</button>
                <button class="page-btn">&gt;</button>
                <button class="page-btn">&gt;|</button>
            </div>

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
                <label class="filter-check"><input type="checkbox" checked> Tất cả sản phẩm</label>
                <label class="filter-check"><input type="checkbox"> <i class="bi bi-phone me-1"></i>Điện thoại</label>
                <label class="filter-check"><input type="checkbox"> <i class="bi bi-laptop me-1"></i>Laptop</label>
                <label class="filter-check"><input type="checkbox"> <i class="bi bi-headphones me-1"></i>Âm thanh</label>
                <label class="filter-check"><input type="checkbox"> <i class="bi bi-handbag me-1"></i>Thời trang</label>
            </div>
            <div class="filter-section">
                <div class="filter-section-title">Khoảng giá</div>
                <div class="price-inputs">
                    <input type="number" placeholder="Từ" min="0">
                    <span class="price-sep">—</span>
                    <input type="number" placeholder="Đến" min="0">
                </div>
                <button class="btn btn-outline-secondary btn-sm w-100" style="border-radius:8px;font-size:13px;">Áp dụng</button>
            </div>
            <div class="filter-section">
                <div class="filter-section-title">Đánh giá</div>
                <div class="star-filter">
                    <div class="star-option active">
                        <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                        <span>5 sao</span>
                    </div>
                    <div class="star-option">
                        <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star"></i>
                        <span>4 sao trở lên</span>
                    </div>
                </div>
            </div>
            <button class="btn w-100" style="background:var(--primary);color:#fff;border-radius:10px;padding:10px;font-size:14px;font-weight:600;border:none;">
                <i class="bi bi-funnel me-1"></i> Áp dụng bộ lọc
            </button>
        </div>
    </div>
</div>

<c:set var="extraJs" value="/assets/js/pages/product-list.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
