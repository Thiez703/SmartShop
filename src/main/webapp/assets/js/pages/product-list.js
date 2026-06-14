// Category filter — "Tất cả" loại trừ các danh mục cụ thể và ngược lại
function initCatFilter(selector) {
    var checkboxes = document.querySelectorAll(selector);
    checkboxes.forEach(function(cb) {
        cb.addEventListener('change', function() {
            if (this.value === '') {
                // Chọn "Tất cả" → bỏ chọn tất cả danh mục khác
                checkboxes.forEach(function(c) {
                    if (c.value !== '') c.checked = false;
                });
            } else {
                // Chọn danh mục cụ thể → bỏ chọn "Tất cả"
                checkboxes.forEach(function(c) {
                    if (c.value === '') c.checked = false;
                });
            }
        });
    });
}
initCatFilter('.cat-filter');
initCatFilter('.cat-filter-m');

// Star filter toggle
document.querySelectorAll('.star-option').forEach(function (opt) {
    opt.addEventListener('click', function () {
        opt.closest('.star-filter').querySelectorAll('.star-option').forEach(function (o) {
            o.classList.remove('active');
        });
        this.classList.add('active');
    });
});

// Sort select → điều hướng ngay, giữ tất cả params hiện tại
var sortSelect = document.getElementById('sortSelect');
if (sortSelect) {
    sortSelect.addEventListener('change', function () {
        var url = new URL(window.location.href);
        url.searchParams.set('sortBy', this.value);
        url.searchParams.set('page', '1');
        window.location.href = url.toString();
    });
}

// Helper: đọc bộ lọc từ sidebar và điều hướng
function applyFilters(catFilterClass, minPriceId, maxPriceId) {
    var url = new URL(window.location.href);

    var catChecked = document.querySelector(catFilterClass + ':checked');
    if (catChecked && catChecked.value) {
        url.searchParams.set('categoryId', catChecked.value);
    } else {
        url.searchParams.delete('categoryId');
    }

    var minEl = document.getElementById(minPriceId);
    var maxEl = document.getElementById(maxPriceId);
    var minVal = minEl ? parseInt(minEl.value) : 0;
    var maxVal = maxEl ? parseInt(maxEl.value) : 10000000;
    if (minVal > 0) url.searchParams.set('minPrice', minVal);
    else url.searchParams.delete('minPrice');
    if (maxVal < 10000000) url.searchParams.set('maxPrice', maxVal);
    else url.searchParams.delete('maxPrice');

    var starActive = document.querySelector('.star-option.active');
    if (starActive && starActive.dataset.rating) {
        url.searchParams.set('minRating', starActive.dataset.rating);
    } else {
        url.searchParams.delete('minRating');
    }

    url.searchParams.set('page', '1');
    window.location.href = url.toString();
}

// Desktop filter button
var applyBtn = document.getElementById('applyFilterBtn');
if (applyBtn) {
    applyBtn.addEventListener('click', function () {
        applyFilters('.cat-filter', 'minPrice', 'maxPrice');
    });
}

// Mobile filter button
var applyBtnMobile = document.getElementById('applyFilterBtnMobile');
if (applyBtnMobile) {
    applyBtnMobile.addEventListener('click', function () {
        applyFilters('.cat-filter-m', 'minPriceMobile', 'maxPriceMobile');
    });
}

// Thêm vào giỏ từ product-list — dùng CartAPI
document.querySelectorAll('.btn-add-cart').forEach(function (btn) {
    btn.addEventListener('click', function (e) {
        e.stopPropagation();
        var productId   = btn.dataset.id;
        var productName = btn.dataset.name || 'Sản phẩm';
        if (!productId) return;

        CartAPI.addItem(productId, 1).then(function (r) {
            if (r && r.redirected) return;
            if (typeof showToast === 'function') showToast(productName + ' đã được thêm vào giỏ!');
            var orig = btn.innerHTML;
            btn.innerHTML = '<i class="bi bi-check-lg me-1"></i> Đã thêm';
            btn.disabled = true;
            setTimeout(function () { btn.innerHTML = orig; btn.disabled = false; }, 1500);
        });
    });
});
