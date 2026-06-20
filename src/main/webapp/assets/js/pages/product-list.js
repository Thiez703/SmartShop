(function() {
    'use strict';

    // Chuyển trang (Phân trang)
    window.goPage = (p) => {
        const url = new URL(window.location.href);
        url.searchParams.set('page', p);
        window.location.href = url.toString();
    };

    // Định dạng tiền tệ
    window.fmtPrice = (val) => parseInt(val).toLocaleString('vi-VN') + ' ₫';

    // Đồng bộ 2 thanh kéo giá (min/max) và hiển thị thanh màu
    function syncDualRange(minId, maxId, labelId, fillId) {
        const min = document.getElementById(minId);
        const max = document.getElementById(maxId);
        const label = document.getElementById(labelId);
        const fill = document.getElementById(fillId);
        
        if (!min || !max) return;

        let minVal = parseInt(min.value);
        let maxVal = parseInt(max.value);
        const maxAllowed = parseInt(min.max);

        if (minVal > maxVal) { 
            max.value = minVal; 
            maxVal = minVal; 
        }

        if (label) {
            const maxText = maxVal >= maxAllowed ? `${window.fmtPrice(maxVal)}+` : window.fmtPrice(maxVal);
            label.textContent = `${window.fmtPrice(minVal)} — ${maxText}`;
        }

        if (fill) {
            const pctMin = (minVal / maxAllowed) * 100;
            const pctMax = (maxVal / maxAllowed) * 100;
            fill.style.left = `${pctMin}%`;
            fill.style.width = `${pctMax - pctMin}%`;
        }
    }

    // Cập nhật khoảng giá giao diện Desktop
    window.updatePriceLabel = () => syncDualRange('minPrice', 'maxPrice', 'priceLabel', 'priceRangeFill');

    // Cập nhật khoảng giá giao diện Mobile
    window.updatePriceLabelMobile = () => syncDualRange('minPriceMobile', 'maxPriceMobile', 'priceLabelMobile', 'priceRangeFillMobile');

    // Thu thập giá trị lọc để xây dựng URL mới
    function buildFilterUrl(filterCard, minPriceId, maxPriceId) {
        const url = new URL(window.location.href);

        url.searchParams.delete('categoryId');
        filterCard.querySelectorAll('input[type="checkbox"]:checked').forEach(cb => {
            if (cb.value) url.searchParams.append('categoryId', cb.value);
        });

        const minEl = document.getElementById(minPriceId);
        const maxEl = document.getElementById(maxPriceId);
        if (minEl) url.searchParams.set('minPrice', minEl.value);
        if (maxEl) url.searchParams.set('maxPrice', maxEl.value);

        const starRow = filterCard.querySelector('.star-filter-row');
        const selectedRating = starRow?.dataset.selected;
        selectedRating ? url.searchParams.set('minRating', selectedRating) : url.searchParams.delete('minRating');
        
        url.searchParams.delete('page');
        return url.toString();
    }

    // Xử lý checkbox danh mục (Tất cả / Riêng lẻ)
    function initCatCheckboxes(groupSelector) {
        const allCb = document.querySelector(`${groupSelector}.cat-all`);
        const specificCbs = document.querySelectorAll(`${groupSelector}:not(.cat-all)`);
        if (!allCb || specificCbs.length === 0) return;

        allCb.addEventListener('change', function() {
            if (this.checked) specificCbs.forEach(cb => cb.checked = false);
        });

        specificCbs.forEach(cb => {
            cb.addEventListener('change', function() {
                if (this.checked) allCb.checked = false;
                const anyChecked = Array.from(specificCbs).some(o => o.checked);
                if (!anyChecked) allCb.checked = true;
            });
        });
    }

    // Đổ màu các ngôi sao đánh giá
    const renderStarRow = (row, val) => {
        row.querySelectorAll('.filter-star-btn').forEach(btn => {
            const n = parseInt(btn.dataset.val);
            const icon = btn.querySelector('i');
            const isActive = n <= val;
            
            icon.className = isActive ? 'bi bi-star-fill' : 'bi bi-star';
            btn.classList.toggle('lit', isActive);
        });
    };

    // Cập nhật nhãn hiển thị số sao đang chọn
    const updateStarLabel = (row, val) => {
        const label = row.querySelector('.filter-star-label');
        if (!label) return;
        label.textContent = !val ? 'Tất cả' : (val === 5 ? '5 sao' : `${val} sao trở lên`);
    };

    document.addEventListener('DOMContentLoaded', () => {
        window.updatePriceLabel();
        window.updatePriceLabelMobile();

        initCatCheckboxes('.cat-filter');
        initCatCheckboxes('.cat-filter-m');

        // Gắn sự kiện cho bộ lọc sao
        document.querySelectorAll('.star-filter-row').forEach(row => {
            const init = parseInt(row.dataset.selected) || 0;
            const resetBtn = row.nextElementSibling;
            
            renderStarRow(row, init);
            updateStarLabel(row, init);
            if (resetBtn && init) resetBtn.classList.add('visible');

            row.querySelectorAll('.filter-star-btn').forEach(btn => {
                btn.addEventListener('mouseenter', () => renderStarRow(row, parseInt(btn.dataset.val)));
                btn.addEventListener('mouseleave', () => renderStarRow(row, parseInt(row.dataset.selected) || 0));
                
                btn.addEventListener('click', () => {
                    const val = parseInt(btn.dataset.val);
                    const cur = parseInt(row.dataset.selected) || 0;
                    const next = (val === cur) ? 0 : val;
                    
                    row.dataset.selected = next || '';
                    renderStarRow(row, next);
                    updateStarLabel(row, next);
                    if (resetBtn) resetBtn.classList.toggle('visible', !!next);
                });
            });

            if (resetBtn) {
                resetBtn.addEventListener('click', function() {
                    row.dataset.selected = '';
                    renderStarRow(row, 0);
                    updateStarLabel(row, 0);
                    this.classList.remove('visible');
                });
            }
        });

        // Thiết lập sự kiện click cho các nút Áp dụng
        const setupApplyBtn = (btnId, minId, maxId) => {
            const btn = document.getElementById(btnId);
            if (btn) btn.addEventListener('click', function() {
                window.location.href = buildFilterUrl(this.closest('.filter-card'), minId, maxId);
            });
        };
        setupApplyBtn('applyFilterBtn', 'minPrice', 'maxPrice');
        setupApplyBtn('applyFilterBtnMobile', 'minPriceMobile', 'maxPriceMobile');

        // Sự kiện đổi kiểu Sắp xếp (Sort by)
        const sortSelect = document.getElementById('sortSelect');
        if (sortSelect) {
            sortSelect.addEventListener('change', function() {
                const url = new URL(window.location.href);
                url.searchParams.set('sortBy', this.value);
                url.searchParams.delete('page');
                window.location.href = url.toString();
            });
        }
    });
})();
