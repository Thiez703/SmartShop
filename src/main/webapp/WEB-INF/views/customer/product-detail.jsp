<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="${not empty product ? product.name : 'Chi tiết sản phẩm'} — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/product-detail.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<c:set var="ctx"   value="${pageContext.request.contextPath}"/>
<c:set var="noImg" value="${ctx}/assets/images/no-image.svg"/>

<main class="page-wrapper">
<div class="container">

    <!-- Breadcrumb -->
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${ctx}/"><i class="bi bi-house-door me-1"></i>Trang chủ</a></li>
            <li class="breadcrumb-item"><a href="${ctx}/products">Sản phẩm</a></li>
            <c:if test="${not empty product.category}">
                <li class="breadcrumb-item">
                    <a href="${ctx}/products?categoryId=${product.category.id}">${product.category.name}</a>
                </li>
            </c:if>
            <li class="breadcrumb-item active" style="font-size:13px;">${product.name}</li>
        </ol>
    </nav>

    <!-- Main product section -->
    <div class="row g-4 mb-4">

        <!-- Gallery (col 5) -->
        <div class="col-lg-5">
            <div class="gallery-main" id="galleryMain">
                <%-- Ảnh chính: lấy ảnh đầu tiên hoặc no-image --%>
                <c:choose>
                    <c:when test="${not empty product.images}">
                        <img id="mainImg" src="${ctx}${product.images[0].imageUrl}" alt="${product.name}"
                             onerror="this.onerror=null;this.src='${noImg}'">
                    </c:when>
                    <c:otherwise>
                        <img id="mainImg" src="${noImg}" alt="${product.name}">
                    </c:otherwise>
                </c:choose>
                <button class="gallery-nav prev" onclick="changeImg(-1)" aria-label="Ảnh trước"><i class="bi bi-chevron-left"></i></button>
                <button class="gallery-nav next" onclick="changeImg(1)"  aria-label="Ảnh tiếp"><i class="bi bi-chevron-right"></i></button>
            </div>
            <%-- Thumbnails --%>
            <div class="gallery-thumbs">
                <c:choose>
                    <c:when test="${not empty product.images}">
                        <c:forEach var="img" items="${product.images}" varStatus="vs">
                            <div class="gallery-thumb ${vs.first ? 'active' : ''}"
                                 onclick="setImg(${vs.index}, this)">
                                <img src="${ctx}${img.imageUrl}" alt="thumb${vs.index + 1}"
                                     onerror="this.onerror=null;this.src='${noImg}'">
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <div class="gallery-thumb active">
                            <img src="${noImg}" alt="no image">
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Product info (col 7) -->
        <div class="col-lg-7">
            <div class="product-detail-name">${product.name}</div>

            <div class="product-meta">
                <div class="rating-stars">
                    <%-- Render số sao từ avgRating (0-5) --%>
                    <c:forEach begin="1" end="5" var="star">
                        <c:choose>
                            <c:when test="${star <= avgRating}">
                                <i class="bi bi-star-fill"></i>
                            </c:when>
                            <c:when test="${star - 0.5 <= avgRating}">
                                <i class="bi bi-star-half"></i>
                            </c:when>
                            <c:otherwise>
                                <i class="bi bi-star"></i>
                            </c:otherwise>
                        </c:choose>
                    </c:forEach>
                </div>
                <span class="rating-count">
                    <c:choose>
                        <c:when test="${totalReviews > 0}">${avgRating} (${totalReviews} đánh giá)</c:when>
                        <c:otherwise>Chưa có đánh giá</c:otherwise>
                    </c:choose>
                </span>
            </div>

            <div class="price-block">
                <span class="price-sale">
                    <fmt:formatNumber value="${product.price}" type="number" groupingUsed="true"/>₫
                </span>
            </div>

            <div class="product-tags">
                <span class="product-tag tag-ship"><i class="bi bi-truck-front-fill"></i> Freeship toàn quốc</span>
                <c:choose>
                    <c:when test="${product.stockQuantity > 0}">
                        <span class="product-tag tag-stock">
                            <i class="bi bi-check-circle-fill"></i> Còn hàng (${product.stockQuantity} sp)
                        </span>
                    </c:when>
                    <c:otherwise>
                        <span class="product-tag" style="background:#fff0f0;color:#c62828;">
                            <i class="bi bi-x-circle-fill"></i> Hết hàng
                        </span>
                    </c:otherwise>
                </c:choose>
            </div>

            <c:if test="${not empty product.description}">
                <div class="product-desc-short">${product.description}</div>
            </c:if>

            <!-- Qty + Add to Cart -->
            <c:choose>
                <c:when test="${empty sessionScope.sessionUser}">
                    <c:url var="loginUrl" value="/login">
                        <c:param name="redirect" value="/product?id=${product.id}"/>
                    </c:url>
                    <div class="qty-wrap">
                        <span class="qty-label">Số lượng:</span>
                        <button type="button" class="qty-btn minus" onclick="changeQty(-1)" aria-label="Giảm"><i class="bi bi-dash"></i></button>
                        <input type="number" class="qty-input" id="qtyInput" value="1" min="1"
                               max="${product.stockQuantity > 0 ? product.stockQuantity : 1}">
                        <button type="button" class="qty-btn plus" onclick="changeQty(1)" aria-label="Tăng"><i class="bi bi-plus"></i></button>
                    </div>
                    <div class="action-btns">
                        <a href="${loginUrl}" class="btn-add-to-cart">
                            <i class="bi bi-cart-plus me-2"></i>Thêm vào giỏ
                        </a>
                        <a href="${loginUrl}" class="btn-buy-now">
                            <i class="bi bi-bag-check me-2"></i>Mua ngay
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <form method="post" action="${ctx}/cart">
                        <input type="hidden" name="action" value="add">
                        <input type="hidden" name="productId" value="${product.id}">
                        <div class="qty-wrap">
                            <span class="qty-label">Số lượng:</span>
                            <button type="button" class="qty-btn minus" onclick="changeQty(-1)" aria-label="Giảm"><i class="bi bi-dash"></i></button>
                            <input type="number" class="qty-input" id="qtyInput" name="quantity" value="1" min="1"
                                   max="${product.stockQuantity > 0 ? product.stockQuantity : 1}">
                            <button type="button" class="qty-btn plus" onclick="changeQty(1)" aria-label="Tăng"><i class="bi bi-plus"></i></button>
                        </div>
                        <div class="action-btns">
                            <button type="submit" class="btn-add-to-cart" ${product.stockQuantity <= 0 ? 'disabled' : ''}>
                                <i class="bi bi-cart-plus me-2"></i>Thêm vào giỏ
                            </button>
                            <button type="button" class="btn-buy-now" onclick="buyNow(${product.id})">
                                <i class="bi bi-bag-check me-2"></i>Mua ngay
                            </button>
                        </div>
                    </form>
                </c:otherwise>
            </c:choose>

            <div class="guarantee-note">
                <i class="bi bi-shield-check me-2 text-success"></i>
                Bảo đảm chính hãng — Đổi trả 7 ngày — Bảo hành 12 tháng
            </div>
        </div>
    </div>

    <!-- Detail Tabs -->
    <div class="detail-tabs">
        <ul class="nav nav-tabs" id="detailTabs" role="tablist">
            <li class="nav-item"><button class="nav-link active" data-bs-toggle="tab" data-bs-target="#tabDesc">Mô tả</button></li>
            <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabReview">
                Đánh giá (${totalReviews > 0 ? totalReviews : 0})
            </button></li>
        </ul>
        <div class="tab-content">
            <!-- Tab Mô tả -->
            <div class="tab-pane fade show active" id="tabDesc">
                <c:choose>
                    <c:when test="${not empty product.description}">
                        <p style="font-size:14px;line-height:1.9;color:var(--text);">${product.description}</p>
                    </c:when>
                    <c:otherwise>
                        <p style="font-size:14px;color:var(--text-muted);">Chưa có mô tả cho sản phẩm này.</p>
                    </c:otherwise>
                </c:choose>
            </div>

            <!-- Tab Đánh giá -->
            <div class="tab-pane fade" id="tabReview">
                <c:choose>
                    <c:when test="${not empty reviews}">
                        <!-- Tổng quan đánh giá -->
                        <div class="review-overview">
                            <div class="review-score">
                                <div class="score">${avgRating}</div>
                                <div class="star-row">
                                    <c:forEach begin="1" end="5" var="star">
                                        <c:choose>
                                            <c:when test="${star <= avgRating}"><i class="bi bi-star-fill"></i></c:when>
                                            <c:when test="${star - 0.5 <= avgRating}"><i class="bi bi-star-half"></i></c:when>
                                            <c:otherwise><i class="bi bi-star"></i></c:otherwise>
                                        </c:choose>
                                    </c:forEach>
                                </div>
                                <div class="total">${totalReviews} đánh giá</div>
                            </div>
                            <%-- pct5..pct1 do servlet tính toán và truyền vào --%>
                            <div class="review-bars">
                                <div class="review-bar-row"><span>5</span><i class="bi bi-star-fill" style="color:#FFA726;font-size:11px;"></i><div class="bar"><div class="fill" style="width:${pct5}%"></div></div><span class="pct">${pct5}%</span></div>
                                <div class="review-bar-row"><span>4</span><i class="bi bi-star-fill" style="color:#FFA726;font-size:11px;"></i><div class="bar"><div class="fill" style="width:${pct4}%"></div></div><span class="pct">${pct4}%</span></div>
                                <div class="review-bar-row"><span>3</span><i class="bi bi-star-fill" style="color:#FFA726;font-size:11px;"></i><div class="bar"><div class="fill" style="width:${pct3}%"></div></div><span class="pct">${pct3}%</span></div>
                                <div class="review-bar-row"><span>2</span><i class="bi bi-star-fill" style="color:#FFA726;font-size:11px;"></i><div class="bar"><div class="fill" style="width:${pct2}%"></div></div><span class="pct">${pct2}%</span></div>
                                <div class="review-bar-row"><span>1</span><i class="bi bi-star-fill" style="color:#FFA726;font-size:11px;"></i><div class="bar"><div class="fill" style="width:${pct1}%"></div></div><span class="pct">${pct1}%</span></div>
                            </div>
                        </div>
                        <!-- Danh sách đánh giá -->
                        <c:forEach var="review" items="${reviews}">
                            <div class="review-item">
                                <div class="d-flex align-items-center gap-3 mb-2">
                                    <div class="review-avatar">
                                        ${fn:substring(review.user.fullname, 0, 1)}
                                    </div>
                                    <div>
                                        <div class="review-name">${review.user.fullname}</div>
                                        <div class="review-stars">
                                            <c:forEach begin="1" end="5" var="s">
                                                <c:choose>
                                                    <c:when test="${s <= review.rating}"><i class="bi bi-star-fill"></i></c:when>
                                                    <c:otherwise><i class="bi bi-star"></i></c:otherwise>
                                                </c:choose>
                                            </c:forEach>
                                        </div>
                                    </div>
                                    <span class="review-date ms-auto">${review.createdAt}</span>
                                </div>
                                <div class="review-text">${review.comment}</div>
                                <c:if test="${not empty review.images}">
                                    <div class="review-img-row">
                                        <c:forEach var="rImg" items="${review.images}">
                                            <img src="${ctx}${rImg.imageUrl}" alt="review-img" class="review-img-thumb"
                                                 style="width: 72px; height: 72px; object-fit: cover; border-radius: 6px; border: 1px solid var(--border);"
                                                 onerror="this.onerror=null;this.src='${noImg}'">
                                        </c:forEach>
                                    </div>
                                </c:if>
                            </div>
                        </c:forEach>
                    </c:when>
                    <c:otherwise>
                        <p class="text-center py-4" style="color:var(--text-muted);font-size:14px;">
                            <i class="bi bi-chat-square me-2"></i>Chưa có đánh giá nào cho sản phẩm này.
                        </p>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <!-- Related products -->
    <c:if test="${not empty relatedProducts}">
    <div class="related-section">
        <div class="section-title">Sản phẩm <span>liên quan</span></div>
        <div class="row g-3">
            <c:forEach var="related" items="${relatedProducts}">
            <div class="col-6 col-md-3">
                <div class="related-card"
                     onclick="location.href='${ctx}/product?id=${related.id}'">
                    <div class="related-img">
                        <c:choose>
                            <c:when test="${not empty related.images}">
                                <img src="${ctx}${related.images[0].imageUrl}" alt="${related.name}" loading="lazy"
                                     onerror="this.onerror=null;this.src='${noImg}'">
                            </c:when>
                            <c:otherwise>
                                <img src="${noImg}" alt="${related.name}" loading="lazy">
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="related-info">
                        <div class="related-name">${related.name}</div>
                        <div class="product-price-wrap mt-1">
                            <span class="price-sale" style="font-size:15px;">
                                <fmt:formatNumber value="${related.price}" type="number" groupingUsed="true"/>₫
                            </span>
                        </div>
                    </div>
                </div>
            </div>
            </c:forEach>
        </div>
    </div>
    </c:if>

</div>
</main>

<c:set var="extraJs" value="/assets/js/pages/product-detail.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
