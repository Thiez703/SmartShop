(function() {
    'use strict';

    window.goPage = function(p) {
        var url = new URL(window.location.href);
        url.searchParams.set('page', p);
        window.location.href = url.toString();
    };

    window.fmtPrice = function(val) {
        return parseInt(val).toLocaleString('vi-VN') + ' ₫';
    };

    function syncDualRange(minId, maxId, labelId, fillId) {
        var min   = document.getElementById(minId);
        var max   = document.getElementById(maxId);
        var label = document.getElementById(labelId);
        var fill  = document.getElementById(fillId);
        if (!min || !max) return;

        var minVal = parseInt(min.value);
        var maxVal = parseInt(max.value);
        var maxAllowed = parseInt(min.max);

        if (minVal > maxVal) { max.value = minVal; maxVal = minVal; }

        if (label) {
            var maxText = maxVal >= maxAllowed
                ? window.fmtPrice(maxVal) + '+'
                : window.fmtPrice(maxVal);
            label.textContent = window.fmtPrice(minVal) + ' — ' + maxText;
        }

        if (fill) {
            var pct = function(v) { return (v / maxAllowed) * 100; };
            fill.style.left  = pct(minVal) + '%';
            fill.style.width = (pct(maxVal) - pct(minVal)) + '%';
        }
    }

    window.updatePriceLabel = function() {
        syncDualRange('minPrice', 'maxPrice', 'priceLabel', 'priceRangeFill');
    };

    window.updatePriceLabelMobile = function() {
        syncDualRange('minPriceMobile', 'maxPriceMobile', 'priceLabelMobile', 'priceRangeFillMobile');
    };

    // Đọc toàn bộ filter từ 1 filter-card rồi build URL
    function buildFilterUrl(filterCard, minPriceId, maxPriceId) {
        var url = new URL(window.location.href);

        // Danh mục — xóa hết categoryId cũ rồi append các id được chọn
        url.searchParams.delete('categoryId');
        filterCard.querySelectorAll('input[type="checkbox"]:checked').forEach(function(cb) {
            if (cb.value) url.searchParams.append('categoryId', cb.value);
        });

        // Khoảng giá
        var minEl = document.getElementById(minPriceId);
        var maxEl = document.getElementById(maxPriceId);
        if (minEl) url.searchParams.set('minPrice', minEl.value);
        if (maxEl) url.searchParams.set('maxPrice', maxEl.value);

        // Đánh giá sao
        var starRow = filterCard.querySelector('.star-filter-row');
        var selectedRating = starRow ? starRow.dataset.selected : '';
        if (selectedRating) {
            url.searchParams.set('minRating', selectedRating);
        } else {
            url.searchParams.delete('minRating');
        }

        url.searchParams.delete('page');
        return url.toString();
    }

    // Áp dụng logic checkbox danh mục cho 1 nhóm (desktop hoặc mobile)
    function initCatCheckboxes(groupSelector) {
        document.querySelectorAll(groupSelector).forEach(function(cb) {
            cb.addEventListener('change', function() {
                if (this.classList.contains('cat-all')) {
                    // Chọn "Tất cả" → bỏ hết danh mục cụ thể
                    if (this.checked) {
                        document.querySelectorAll(groupSelector + ':not(.cat-all)').forEach(function(o) {
                            o.checked = false;
                        });
                    }
                } else {
                    // Chọn danh mục cụ thể → bỏ "Tất cả"
                    if (this.checked) {
                        document.querySelectorAll(groupSelector + '.cat-all').forEach(function(o) {
                            o.checked = false;
                        });
                    }
                    // Nếu không còn danh mục nào được chọn → tự động check lại "Tất cả"
                    var anyChecked = document.querySelectorAll(groupSelector + ':not(.cat-all):checked').length > 0;
                    if (!anyChecked) {
                        document.querySelectorAll(groupSelector + '.cat-all').forEach(function(o) {
                            o.checked = true;
                        });
                    }
                }
            });
        });
    }

    document.addEventListener('DOMContentLoaded', function() {
        window.updatePriceLabel();
        window.updatePriceLabelMobile();

        // ── Category checkboxes ──
        initCatCheckboxes('.cat-filter');
        initCatCheckboxes('.cat-filter-m');

        // ── Star filter — interactive ──
        function renderStarRow(row, val) {
            row.querySelectorAll('.filter-star-btn').forEach(function(btn) {
                var n = parseInt(btn.dataset.val);
                var icon = btn.querySelector('i');
                if (n <= val) {
                    icon.className = 'bi bi-star-fill';
                    btn.classList.add('lit');
                } else {
                    icon.className = 'bi bi-star';
                    btn.classList.remove('lit');
                }
            });
        }

        function updateStarLabel(row, val) {
            var label = row.querySelector('.filter-star-label');
            if (!label) return;
            if (!val) { label.textContent = 'Tất cả'; return; }
            label.textContent = val === 5 ? '5 sao' : val + ' sao trở lên';
        }

        document.querySelectorAll('.star-filter-row').forEach(function(row) {
            // Khởi tạo trạng thái từ server (minRating truyền xuống)
            var init = parseInt(row.dataset.selected) || 0;
            renderStarRow(row, init);
            updateStarLabel(row, init);
            var resetBtn = row.nextElementSibling;
            if (resetBtn && init) resetBtn.classList.add('visible');

            row.querySelectorAll('.filter-star-btn').forEach(function(btn) {
                // Hover: fill tạm
                btn.addEventListener('mouseenter', function() {
                    renderStarRow(row, parseInt(this.dataset.val));
                });
                btn.addEventListener('mouseleave', function() {
                    renderStarRow(row, parseInt(row.dataset.selected) || 0);
                });
                // Click: chọn hoặc bỏ chọn (toggle)
                btn.addEventListener('click', function() {
                    var val = parseInt(this.dataset.val);
                    var cur = parseInt(row.dataset.selected) || 0;
                    var next = (val === cur) ? 0 : val;
                    row.dataset.selected = next || '';
                    renderStarRow(row, next);
                    updateStarLabel(row, next);
                    var rb = row.nextElementSibling;
                    if (rb) rb.classList.toggle('visible', !!next);
                });
            });

            // Nút "Tất cả đánh giá"
            if (resetBtn) {
                resetBtn.addEventListener('click', function() {
                    row.dataset.selected = '';
                    renderStarRow(row, 0);
                    updateStarLabel(row, 0);
                    this.classList.remove('visible');
                });
            }
        });

        // ── Apply filter (desktop) ──
        var applyBtn = document.getElementById('applyFilterBtn');
        if (applyBtn) {
            applyBtn.addEventListener('click', function() {
                window.location.href = buildFilterUrl(this.closest('.filter-card'), 'minPrice', 'maxPrice');
            });
        }

        // ── Apply filter (mobile) ──
        var applyBtnMobile = document.getElementById('applyFilterBtnMobile');
        if (applyBtnMobile) {
            applyBtnMobile.addEventListener('click', function() {
                window.location.href = buildFilterUrl(this.closest('.filter-card'), 'minPriceMobile', 'maxPriceMobile');
            });
        }

        // ── Sort select ──
        var sortSelect = document.getElementById('sortSelect');
        if (sortSelect) {
            sortSelect.addEventListener('change', function() {
                var url = new URL(window.location.href);
                url.searchParams.set('sortBy', this.value);
                url.searchParams.delete('page');
                window.location.href = url.toString();
            });
        }
    });
})();