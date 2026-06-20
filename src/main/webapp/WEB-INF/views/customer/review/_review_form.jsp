<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:if test="${not reviewSuccess}">
<form id="reviewForm" method="POST" action="${ctx}/review" enctype="multipart/form-data">
    <!-- Hidden fields -->
    <input type="hidden" name="productId" value="${product.id}">
    <input type="hidden" name="orderId"   value="${orderId}">

    <!-- Stars -->
    <div class="star-selector">
        <div class="star-selector-label">Chất lượng sản phẩm <span class="text-danger">*</span></div>
        <div class="stars-row">
            <button type="button" class="star-btn" data-val="1" onclick="setRating(1)" onmouseover="hoverRating(1)" onmouseout="resetHover()">
                <i class="bi bi-star"></i>
            </button>
            <button type="button" class="star-btn" data-val="2" onclick="setRating(2)" onmouseover="hoverRating(2)" onmouseout="resetHover()">
                <i class="bi bi-star"></i>
            </button>
            <button type="button" class="star-btn" data-val="3" onclick="setRating(3)" onmouseover="hoverRating(3)" onmouseout="resetHover()">
                <i class="bi bi-star"></i>
            </button>
            <button type="button" class="star-btn" data-val="4" onclick="setRating(4)" onmouseover="hoverRating(4)" onmouseout="resetHover()">
                <i class="bi bi-star"></i>
            </button>
            <button type="button" class="star-btn" data-val="5" onclick="setRating(5)" onmouseover="hoverRating(5)" onmouseout="resetHover()">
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

    <!-- AJAX error -->
    <div id="ajaxError" style="display:none;align-items:center;gap:8px;border-radius:10px;font-size:13px;"
         class="alert alert-danger mt-3 mb-0">
        <i class="bi bi-exclamation-circle-fill flex-shrink-0"></i>
        <span id="ajaxErrorMsg"></span>
    </div>

    <!-- Submit -->
    <button type="submit" class="btn-submit" id="btnSubmit">
        <i class="bi bi-send me-1"></i>Gửi đánh giá
    </button>
</form>
</c:if>