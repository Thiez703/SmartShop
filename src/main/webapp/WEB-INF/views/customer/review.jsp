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

        <form id="reviewForm" enctype="multipart/form-data">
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
            <button type="button" class="btn-submit" id="btnSubmit" onclick="submitReview()">
                <i class="bi bi-send me-1"></i>Gửi đánh giá
            </button>
        </form>

        <!-- Success state -->
        <div id="successState" style="display:none;text-align:center;padding:32px 0 8px;">
            <div style="font-size:52px;margin-bottom:16px;">✅</div>
            <div style="font-size:18px;font-weight:700;color:var(--text);margin-bottom:8px;">
                Đánh giá của bạn đã được gửi thành công!
            </div>
            <div style="font-size:14px;color:var(--text-muted);margin-bottom:24px;">
                Cảm ơn bạn đã chia sẻ trải nghiệm về sản phẩm.
            </div>
            <a href="${ctx}/orders/detail?id=${orderId}"
               style="display:inline-flex;align-items:center;gap:8px;background:var(--primary);color:#fff;
                      border-radius:12px;padding:12px 24px;font-size:14px;font-weight:600;text-decoration:none;">
                <i class="bi bi-arrow-left"></i>Quay lại đơn hàng
            </a>
        </div>
    </div>
</div>
</main>

<script>
// ── Star rating ───────────────────────────────────────────────────
var currentRating = 0;
var starLabels = ['', 'Tệ', 'Không tốt', 'Bình thường', 'Tốt', 'Tuyệt vời'];

function setRating(val) {
    currentRating = val;
    document.getElementById('ratingValue').value = val;
    document.getElementById('starText').textContent = starLabels[val];
    renderStars(val, false);
}

function hoverRating(val) {
    renderStars(val, true);
}

function resetHover() {
    renderStars(currentRating, false);
}

function renderStars(val, isHover) {
    document.querySelectorAll('.star-btn').forEach(function(btn, idx) {
        var icon = btn.querySelector('i');
        btn.classList.remove('active', 'hovered');
        if (idx < val) {
            btn.classList.add(isHover ? 'hovered' : 'active');
            icon.className = 'bi bi-star-fill';
        } else {
            icon.className = 'bi bi-star';
        }
    });
}

// ── Image preview (dùng DataTransfer để quản lý files) ───────────
var selectedFiles = new DataTransfer();
var MAX_IMAGES = 5;

function previewImages(input) {
    Array.from(input.files).forEach(function(file) {
        if (selectedFiles.items.length < MAX_IMAGES) {
            selectedFiles.items.add(file);
        }
    });
    // Reset input để có thể chọn lại cùng file
    input.value = '';
    renderPreviews();
}

function renderPreviews() {
    var grid = document.getElementById('previewGrid');
    grid.innerHTML = '';
    Array.from(selectedFiles.files).forEach(function(file, idx) {
        var reader = new FileReader();
        reader.onload = function(e) {
            var item = document.createElement('div');
            item.className = 'preview-item';
            item.innerHTML =
                '<img src="' + e.target.result + '" alt="preview">' +
                '<button type="button" class="preview-remove" onclick="removeImage(' + idx + ')" title="Xóa">' +
                '<i class="bi bi-x"></i></button>';
            grid.appendChild(item);
        };
        reader.readAsDataURL(file);
    });
    var label = document.querySelector('.upload-btn');
    if (label) {
        label.style.display = selectedFiles.items.length >= MAX_IMAGES ? 'none' : '';
    }
}

function removeImage(idx) {
    var newDt = new DataTransfer();
    Array.from(selectedFiles.files).forEach(function(file, i) {
        if (i !== idx) newDt.items.add(file);
    });
    selectedFiles = newDt;
    renderPreviews();
}

// ── AJAX submit ───────────────────────────────────────────────────
function submitReview() {
    var rating  = parseInt(document.getElementById('ratingValue').value);
    var comment = document.getElementById('reviewComment').value.trim();

    if (rating < 1) {
        showError('Vui lòng chọn số sao đánh giá.');
        return;
    }
    if (comment.length < 20) {
        showError('Nhận xét phải có ít nhất 20 ký tự.');
        return;
    }

    hideError();

    var btn = document.getElementById('btnSubmit');
    btn.disabled = true;
    btn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Đang gửi...';

    // Xây FormData thủ công từ selectedFiles (không dùng form.files vì đã bị reset)
    var fd = new FormData();
    fd.append('productId', document.querySelector('[name="productId"]').value);
    fd.append('orderId',   document.querySelector('[name="orderId"]').value);
    fd.append('rating',    rating);
    fd.append('comment',   document.getElementById('reviewComment').value);
    Array.from(selectedFiles.files).forEach(function(file) {
        fd.append('images', file);
    });

    fetch('${ctx}/review', { method: 'POST', body: fd })
        .then(function(res) { return res.text(); })
        .then(function(text) {
            if (text.trim() === 'OK') {
                document.getElementById('reviewForm').style.display = 'none';
                document.getElementById('successState').style.display = 'block';
            } else {
                var msg = text.startsWith('ERROR:')
                    ? text.substring(6).trim()
                    : 'Có lỗi xảy ra, vui lòng thử lại.';
                showError(msg);
                btn.disabled = false;
                btn.innerHTML = '<i class="bi bi-send me-1"></i>Gửi đánh giá';
            }
        })
        .catch(function() {
            showError('Mất kết nối, vui lòng kiểm tra mạng và thử lại.');
            btn.disabled = false;
            btn.innerHTML = '<i class="bi bi-send me-1"></i>Gửi đánh giá';
        });
}

function showError(msg) {
    var el = document.getElementById('ajaxError');
    document.getElementById('ajaxErrorMsg').textContent = msg;
    el.style.display = 'flex';
    el.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
}

function hideError() {
    document.getElementById('ajaxError').style.display = 'none';
}

// ── Char counter ──────────────────────────────────────────────────
document.addEventListener('DOMContentLoaded', function() {
    var textarea = document.getElementById('reviewComment');
    var charCount = document.getElementById('charCount');
    if (textarea && charCount) {
        textarea.addEventListener('input', function() {
            charCount.textContent = this.value.length;
        });
    }
});
</script>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
