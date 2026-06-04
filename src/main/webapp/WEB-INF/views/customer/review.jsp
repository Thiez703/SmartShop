<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Đánh giá sản phẩm — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/review.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<c:set var="ctx"   value="${pageContext.request.contextPath}"/>
<c:set var="noImg" value="${ctx}/assets/images/no-image.svg"/>

<main class="page-wrapper">
<div class="container">
    <div class="review-card">
        <div class="review-card-title">
            <i class="bi bi-star-half" style="color:var(--primary);"></i>
            Đánh giá sản phẩm
        </div>

        <!-- Thông tin sản phẩm được đánh giá -->
        <div class="review-product">
            <div class="review-product-img">
                <c:choose>
                    <c:when test="${not empty product.images}">
                        <img src="${pageContext.request.contextPath}${product.images[0].imageUrl}" alt="${product.name}"
                             onerror="this.onerror=null;this.src='${noImg}'">
                    </c:when>
                    <c:otherwise>
                        <img src="${noImg}" alt="${not empty product ? product.name : 'Sản phẩm'}">
                    </c:otherwise>
                </c:choose>
            </div>
            <div>
                <div class="review-product-name">${product.name}</div>
                <div class="review-product-cat">
                    <i class="bi bi-tag me-1"></i>
                    ${not empty product.category ? product.category.name : 'Sản phẩm'}
                </div>
            </div>
        </div>

        <c:if test="${not empty errorMsg}">
        <div class="alert alert-danger d-flex align-items-center gap-2 mb-3" style="border-radius:10px;font-size:13px;">
            <i class="bi bi-exclamation-circle-fill"></i> ${errorMsg}
        </div>
        </c:if>

        <form id="reviewForm" method="post" action="${ctx}/review">
            <!-- Hidden fields -->
            <input type="hidden" name="productId" value="${product.id}">
            <input type="hidden" name="orderId"   value="${orderId}">

            <!-- Stars -->
            <div class="star-selector">
                <div class="star-selector-label">Chất lượng sản phẩm <span class="text-danger">*</span></div>
                <div class="stars-row">
                    <button type="button" class="star-btn" data-val="1" onclick="setRating(1)" onmouseenter="hoverRating(1)" onmouseleave="resetHover()">
                        <i class="bi bi-star"></i>
                    </button>
                    <button type="button" class="star-btn" data-val="2" onclick="setRating(2)" onmouseenter="hoverRating(2)" onmouseleave="resetHover()">
                        <i class="bi bi-star"></i>
                    </button>
                    <button type="button" class="star-btn" data-val="3" onclick="setRating(3)" onmouseenter="hoverRating(3)" onmouseleave="resetHover()">
                        <i class="bi bi-star"></i>
                    </button>
                    <button type="button" class="star-btn" data-val="4" onclick="setRating(4)" onmouseenter="hoverRating(4)" onmouseleave="resetHover()">
                        <i class="bi bi-star"></i>
                    </button>
                    <button type="button" class="star-btn" data-val="5" onclick="setRating(5)" onmouseenter="hoverRating(5)" onmouseleave="resetHover()">
                        <i class="bi bi-star"></i>
                    </button>
                    <span class="star-text" id="starText">Chọn số sao</span>
                </div>
                <input type="hidden" id="ratingValue" name="rating" value="0">
            </div>

            <!-- Comment -->
            <div class="mb-4">
                <div class="review-label">Nhận xét của bạn <span class="text-danger">*</span></div>
                <textarea class="review-textarea" name="comment"
                          placeholder="Chia sẻ cảm nhận về sản phẩm, chất lượng, mẫu mã... (ít nhất 20 ký tự)"
                          id="reviewComment"></textarea>
                <div style="font-size:11px;color:var(--text-muted);text-align:right;margin-top:4px;">
                    <span id="charCount">0</span>/500
                </div>
            </div>

            <!-- Image upload -->
            <div class="upload-section">
                <div class="review-label">Thêm ảnh</div>
                <label class="upload-btn">
                    <i class="bi bi-camera me-1"></i>Thêm ảnh (tối đa 5 ảnh)
                    <input type="file" id="imageUpload" name="images" accept="image/*" multiple onchange="previewImages(this)">
                </label>
                <div class="preview-grid" id="previewGrid"></div>
            </div>

            <!-- Submit -->
            <button type="submit" class="btn-submit">
                <i class="bi bi-send me-1"></i>Gửi đánh giá
            </button>
        </form>
    </div>
</div>
</main>

<c:set var="extraJs" value="/assets/js/pages/review.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
