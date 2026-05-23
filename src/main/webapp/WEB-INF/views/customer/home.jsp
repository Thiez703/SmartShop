<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<%-- Truyền tiêu đề trang cho header.jsp --%>
<c:set var="pageTitle" value="SmartShop — Trang chủ" scope="request"/>

<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<!-- ================================================================
     MAIN CONTENT — TRANG CHỦ SMARTSHOP
     ================================================================ -->
<main>

    <!-- ============================================================
         1. HERO SLIDER (3 slide, tự động 3s, prev/next, dot)
         ============================================================ -->
    <section class="hero-slider" aria-label="Banner trang chủ">

        <!-- Slide 1: Gradient xanh -->
        <div class="slide slide-1">
            <div class="slide-content">
                <h1 class="slide-title">Mua sắm<br>thông minh</h1>
                <p class="slide-sub">Hàng ngàn sản phẩm — Giao hàng tận nơi</p>
                <a href="${pageContext.request.contextPath}/products" class="slide-cta slide-cta-primary">
                    Khám phá ngay →
                </a>
            </div>
            <%-- Slide 1 Visual --%>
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

        <!-- Slide 2: Gradient cam -->
        <div class="slide slide-2">
            <div class="slide-content">
                <h1 class="slide-title">Ưu đãi<br>hôm nay</h1>
                <p class="slide-sub">Giảm đến <strong>50%</strong> — Số lượng có hạn!</p>
                <a href="${pageContext.request.contextPath}/products?filter=sale" class="slide-cta slide-cta-white">
                    Mua ngay →
                </a>
            </div>
            <%-- Slide 2 Visual: hiển thị "50% OFF" dạng typography --%>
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

        <!-- Slide 3: Gradient chéo xanh → cam -->
        <div class="slide slide-3">
            <div class="slide-content">
                <h1 class="slide-title">Freeship<br>toàn quốc</h1>
                <p class="slide-sub">Miễn phí giao hàng — Đơn hàng từ 150.000 ₫</p>
                <a href="${pageContext.request.contextPath}/products" class="slide-cta slide-cta-primary">
                    Mua sắm ngay →
                </a>
            </div>
            <%-- Slide 3 Visual --%>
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

        <!-- Nút Prev / Next -->
        <button class="slider-btn slider-prev" aria-label="Slide trước">&#8249;</button>
        <button class="slider-btn slider-next" aria-label="Slide tiếp">&#8250;</button>

        <!-- Dot indicators -->
        <div class="slider-dots" role="tablist">
            <button class="dot" role="tab" aria-label="Slide 1"></button>
            <button class="dot" role="tab" aria-label="Slide 2"></button>
            <button class="dot" role="tab" aria-label="Slide 3"></button>
        </div>

    </section>
    <!-- END HERO SLIDER -->

    <!-- ============================================================
         2. THANH THỐNG KÊ
         ============================================================ -->
    <section class="stats-bar" aria-label="Thống kê SmartShop">
        <div class="container">
            <div class="row g-0 text-center">
                <div class="col-6 col-md-3">
                    <div class="stat-item justify-content-center">
                        <i class="bi bi-bag-check stat-icon"></i>
                        <div>
                            <div class="stat-number">1.000+</div>
                            <div class="stat-label">Sản phẩm</div>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="stat-item justify-content-center">
                        <i class="bi bi-truck stat-icon"></i>
                        <div>
                            <div class="stat-number">63</div>
                            <div class="stat-label">Tỉnh thành</div>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="stat-item justify-content-center">
                        <i class="bi bi-star-fill stat-icon"></i>
                        <div>
                            <div class="stat-number">4.8/5</div>
                            <div class="stat-label">Đánh giá</div>
                        </div>
                    </div>
                </div>
                <div class="col-6 col-md-3">
                    <div class="stat-item justify-content-center">
                        <i class="bi bi-shield-check stat-icon"></i>
                        <div>
                            <div class="stat-number">100%</div>
                            <div class="stat-label">Bảo mật</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- END STATS BAR -->

    <!-- ============================================================
         3. DANH MỤC NỔI BẬT
         ============================================================ -->
    <section class="categories-section" aria-label="Danh mục sản phẩm">
        <div class="container">
            <h2 class="section-title">Danh mục <span>sản phẩm</span></h2>
            <div class="accent-bar"></div>

            <div class="category-scroll" role="list">
                <c:choose>
                    <%-- Nếu servlet truyền ${categories} → render thật --%>
                    <c:when test="${not empty categories}">
                        <c:forEach var="cat" items="${categories}">
                            <a href="${pageContext.request.contextPath}/category?id=${cat.id}"
                               class="category-card" role="listitem">
                                <span class="cat-icon">${not empty cat.icon ? cat.icon : '📦'}</span>
                                <span class="cat-name">${cat.name}</span>
                            </a>
                        </c:forEach>
                    </c:when>
                    <%-- Fallback tĩnh khi chưa có servlet --%>
                    <c:otherwise>
                        <a href="#" class="category-card" role="listitem"><i class="bi bi-phone cat-icon"></i><span class="cat-name">Điện thoại</span></a>
                        <a href="#" class="category-card" role="listitem"><i class="bi bi-laptop cat-icon"></i><span class="cat-name">Laptop</span></a>
                        <a href="#" class="category-card" role="listitem"><i class="bi bi-headphones cat-icon"></i><span class="cat-name">Âm thanh</span></a>
                        <a href="#" class="category-card" role="listitem"><i class="bi bi-handbag cat-icon"></i><span class="cat-name">Thời trang</span></a>
                        <a href="#" class="category-card" role="listitem"><i class="bi bi-house cat-icon"></i><span class="cat-name">Nhà cửa</span></a>
                        <a href="#" class="category-card" role="listitem"><i class="bi bi-book cat-icon"></i><span class="cat-name">Sách</span></a>
                        <a href="#" class="category-card" role="listitem"><i class="bi bi-dribbble cat-icon"></i><span class="cat-name">Thể thao</span></a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </section>
    <!-- END CATEGORIES -->

    <!-- ============================================================
         4. FLASH SALE
         ============================================================ -->
    <section class="flash-sale-section" aria-label="Flash Sale">
        <div class="container">

            <!-- Header + Countdown -->
            <div class="flash-sale-header">
                <span class="flash-sale-title"><i class="bi bi-lightning-charge-fill me-1"></i> FLASH SALE</span>
                <div class="countdown-wrap" aria-live="polite" aria-label="Đếm ngược thời gian">
                    <span class="countdown-label">Kết thúc sau</span>
                    <span class="countdown-block" id="cd-h">00</span>
                    <span class="countdown-sep">:</span>
                    <span class="countdown-block" id="cd-m">00</span>
                    <span class="countdown-sep">:</span>
                    <span class="countdown-block" id="cd-s">00</span>
                </div>
            </div>

            <!-- 4 sản phẩm sale (tĩnh / placeholder cho Sprint 1) -->
            <div class="row g-2">

                <c:choose>
                    <c:when test="${not empty saleProducts}">
                        <c:forEach var="product" items="${saleProducts}" varStatus="s">
                            <c:if test="${s.index < 4}">
                                <div class="col-6 col-md-3">
                                    <div class="flash-product-card">
                                        <div class="product-img-wrap">
                                            <img src="${not empty product.mainImageUrl ? product.mainImageUrl : 'https://placehold.co/300x300/F37021/white?text=SALE'}"
                                                 alt="${product.name}" loading="lazy">
                                            <span class="flash-discount-badge">-50%</span>
                                        </div>
                                        <div class="card-body">
                                            <p class="product-name mb-1">${product.name}</p>
                                            <div class="product-price-wrap">
                                                <span class="price-sale">
                                                    <fmt:formatNumber value="${product.price}" type="number" groupingUsed="true"/>₫
                                                </span>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </c:if>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <%-- Placeholder cards --%>
                        <c:forEach begin="1" end="4" var="i">
                            <div class="col-6 col-md-3">
                                <div class="flash-product-card">
                                    <div class="product-img-wrap">
                                        <img src="https://placehold.co/300x300/ffffff/F37021?text=SALE+${i}"
                                             alt="Sản phẩm sale ${i}" loading="lazy">
                                        <span class="flash-discount-badge">-${i * 10}%</span>
                                    </div>
                                    <div class="card-body">
                                        <p class="product-name mb-1"
                                           style="font-size:13px;font-weight:500;min-height:36px;
                                                  display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;">
                                            Sản phẩm Flash Sale ${i}
                                        </p>
                                        <div class="product-price-wrap">
                                            <span class="price-sale">${i * 199000}₫</span>
                                            <span class="price-original">${i * 399000}₫</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </c:otherwise>
                </c:choose>

            </div><!-- /row -->
        </div>
    </section>
    <!-- END FLASH SALE -->

    <!-- ============================================================
         5. SẢN PHẨM NỔI BẬT
         ============================================================ -->
    <section class="products-section" aria-label="Sản phẩm nổi bật">
        <div class="container">

            <!-- Tiêu đề + Tabs -->
            <div class="d-flex align-items-start flex-column flex-sm-row
                         justify-content-sm-between gap-3 mb-1">
                <div>
                    <h2 class="section-title">Sản phẩm <span>nổi bật</span></h2>
                    <div class="accent-bar"></div>
                </div>
                <div class="section-tabs" role="tablist">
                    <button class="tab-btn active" data-filter="all"    role="tab">Tất cả</button>
                    <button class="tab-btn"         data-filter="newest" role="tab">Mới nhất</button>
                    <button class="tab-btn"         data-filter="bestseller" role="tab">Bán chạy</button>
                    <button class="tab-btn"         data-filter="good-price" role="tab">Giá tốt</button>
                </div>
            </div>

            <%-- ── Skeleton Loading (hiện khi chưa có data) ── --%>
            <c:if test="${empty products}">
                <div class="skeleton-grid">
                    <div class="row products-grid">
                        <c:forEach begin="1" end="8" var="sk">
                            <div class="col-6 col-md-4 col-lg-3">
                                <div class="skeleton-card">
                                    <div class="skeleton skeleton-img"></div>
                                    <div class="skeleton skeleton-text w-80"></div>
                                    <div class="skeleton skeleton-text w-60"></div>
                                    <div class="skeleton skeleton-text w-40" style="margin-bottom:12px;"></div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </c:if>

            <%-- ── Product Grid thật (từ Servlet) ── --%>
            <c:if test="${not empty products}">
                <div class="real-product-grid">
                    <div class="row products-grid">
                        <c:forEach var="product" items="${products}">
                            <div class="col-6 col-md-4 col-lg-3">
                                <div class="product-card"
                                     onclick="location.href='${pageContext.request.contextPath}/product?id=${product.id}'">

                                    <!-- Hình ảnh -->
                                    <div class="product-img-wrap">
                                        <c:choose>
                                            <c:when test="${not empty product.images}">
                                                <img src="${product.images[0].imageUrl}"
                                                     alt="${product.name}" loading="lazy">
                                            </c:when>
                                            <c:otherwise>
                                                <img src="https://placehold.co/300x300/F5F7FA/BDBDBD?text=${product.name}"
                                                     alt="${product.name}" loading="lazy">
                                            </c:otherwise>
                                        </c:choose>

                                        <%-- Badge "Mới" --%>
                                        <span class="badge-new">Mới</span>

                                        <%-- Nút yêu thích --%>
                                        <button class="btn-wishlist" title="Yêu thích"
                                                onclick="event.stopPropagation()"><i class="bi bi-heart"></i></button>

                                        <%-- Nút thêm giỏ (hiện khi hover card) --%>
                                        <button class="btn-add-cart"
                                                data-id="${product.id}"
                                                data-name="${product.name}"
                                                onclick="event.stopPropagation()">
                                            <i class="bi bi-cart-plus me-1"></i> Thêm vào giỏ
                                        </button>
                                    </div>

                                    <!-- Thông tin sản phẩm -->
                                    <div class="product-info">
                                        <span class="product-category">
                                            ${not empty product.category ? product.category.name : 'Sản phẩm'}
                                        </span>
                                        <h3 class="product-name">${product.name}</h3>
                                        <div class="product-rating">
                                            <span class="stars">★★★★★</span>
                                            <span>(${not empty product.reviewCount ? product.reviewCount : 0})</span>
                                        </div>
                                        <span class="product-sold">
                                            Đã bán: ${not empty product.soldCount ? product.soldCount : 0}
                                        </span>
                                        <div class="product-price-wrap">
                                            <span class="price-sale">
                                                <fmt:formatNumber value="${product.price}"
                                                                  type="number" groupingUsed="true"/>₫
                                            </span>
                                            <c:if test="${not empty product.originalPrice}">
                                                <span class="price-original">
                                                    <fmt:formatNumber value="${product.originalPrice}"
                                                                      type="number" groupingUsed="true"/>₫
                                                </span>
                                            </c:if>
                                            <span class="tag-freeship">Freeship</span>
                                        </div>
                                    </div>

                                </div><%-- /product-card --%>
                            </div>
                        </c:forEach>
                    </div><%-- /row --%>
                </div><%-- /real-product-grid --%>
            </c:if>

        </div><%-- /container --%>
    </section>
    <!-- END PRODUCTS -->

    <!-- ============================================================
         6. PHÂN TRANG
         ============================================================ -->
    <c:if test="${not empty products and totalPages > 1}">
    <nav class="pagination-section" aria-label="Phân trang sản phẩm">
        <div class="container">
            <div class="paging">

                <!-- |< Trang đầu -->
                <button class="page-btn wide ${currentPage == 1 ? 'disabled' : ''}"
                        onclick="goPage(1)" aria-label="Trang đầu">|&lt;</button>

                <!-- << Trang trước -->
                <button class="page-btn ${currentPage <= 1 ? 'disabled' : ''}"
                        onclick="goPage(${currentPage - 1})" aria-label="Trang trước">&lt;</button>

                <!-- Các số trang -->
                <c:forEach begin="1" end="${totalPages}" var="p">
                    <c:choose>
                        <c:when test="${p == currentPage}">
                            <button class="page-btn active" aria-current="page">${p}</button>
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

                <!-- >> Trang sau -->
                <button class="page-btn ${currentPage >= totalPages ? 'disabled' : ''}"
                        onclick="goPage(${currentPage + 1})" aria-label="Trang sau">&gt;</button>

                <!-- >| Trang cuối -->
                <button class="page-btn wide ${currentPage >= totalPages ? 'disabled' : ''}"
                        onclick="goPage(${totalPages})" aria-label="Trang cuối">&gt;|</button>

            </div>
        </div>
    </nav>
    <script>
        function goPage(p) {
            const url = new URL(window.location.href);
            url.searchParams.set('page', p);
            window.location.href = url.toString();
        }
    </script>
    </c:if>
    <!-- END PAGINATION -->

</main>
<!-- END MAIN -->

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
