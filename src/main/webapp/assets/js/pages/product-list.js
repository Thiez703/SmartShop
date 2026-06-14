(function() {
    'use strict';
    var ctx = (document.querySelector('meta[name="ctx"]') || {content: ''}).content;

    window.goPage = function(p) {
        var url = new URL(window.location.href);
        url.searchParams.set('page', p);
        window.location.href = url.toString();
    };

    window.fmtPrice = function(val) {
        return parseInt(val).toLocaleString('vi-VN') + ' ₫';
    };

    window.updatePriceLabel = function() {
        var min = document.getElementById('minPrice');
        var max = document.getElementById('maxPrice');
        var label = document.getElementById('priceLabel');
        if (!min || !max || !label) return;
        if (parseInt(min.value) > parseInt(max.value)) max.value = min.value;
        label.textContent = window.fmtPrice(min.value) + ' — ' + window.fmtPrice(max.value);
    };

    window.updatePriceLabelMobile = function() {
        var min = document.getElementById('minPriceMobile');
        var max = document.getElementById('maxPriceMobile');
        var label = document.getElementById('priceLabelMobile');
        if (!min || !max || !label) return;
        if (parseInt(min.value) > parseInt(max.value)) max.value = min.value;
        label.textContent = window.fmtPrice(min.value) + ' — ' + window.fmtPrice(max.value);
    };

    document.addEventListener('DOMContentLoaded', function() {
        window.updatePriceLabel();
        window.updatePriceLabelMobile();

        // Thêm logic lọc (nếu chưa có trong product-list.js cũ)
        var applyBtn = document.getElementById('applyFilterBtn');
        if (applyBtn) {
            applyBtn.addEventListener('click', function() {
                var url = new URL(window.location.href);
                var min = document.getElementById('minPrice').value;
                var max = document.getElementById('maxPrice').value;
                url.searchParams.set('minPrice', min);
                url.searchParams.set('maxPrice', max);
                url.searchParams.delete('page');
                window.location.href = url.toString();
            });
        }
        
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