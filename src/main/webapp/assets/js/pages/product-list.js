(function() {
    'use strict';

    // 1. Hàm giúp đổi trang (Phân trang)
    // Khi bấm vào số trang, nó sẽ đổi địa chỉ URL và tải lại trang web
    window.goPage = function(pageNumber) {
        // Lấy đường link hiện tại của trình duyệt
        let url = new URL(window.location.href);
        // Thay đổi hoặc thêm tham số 'page' vào link
        url.searchParams.set('page', pageNumber);
        // Chuyển hướng sang link mới
        window.location.href = url.toString();
    };

    // 2. Hàm định dạng tiền tệ sang chuẩn Việt Nam (ví dụ: 10000 -> 10.000 ₫)
    window.fmtPrice = function(value) {
        return parseInt(value).toLocaleString('vi-VN') + ' ₫';
    };

    // 3. Hàm đồng bộ thanh trượt giá (Dual Range Slider)
    function syncDualRange(minId, maxId, labelId, fillId) {
        let minInput = document.getElementById(minId);
        let maxInput = document.getElementById(maxId);
        let label = document.getElementById(labelId);
        let fill = document.getElementById(fillId);

        // Nếu không tìm thấy các thanh kéo trên giao diện thì dừng lại
        if (!minInput || !maxInput) {
            return;
        }

        let minVal = parseInt(minInput.value);
        let maxVal = parseInt(maxInput.value);
        let maxAllowed = parseInt(minInput.max);

        // Chặn không cho người dùng kéo giá trị Min vượt quá Max
        if (minVal > maxVal) {
            maxVal = minVal;
            maxInput.value = minVal;
        }

        // Cập nhật dòng chữ hiển thị giá (ví dụ: 0 ₫ - 500.000 ₫)
        if (label) {
            let maxText = window.fmtPrice(maxVal);
            // Nếu kéo kịch kim thì thêm dấu + (ví dụ: 5.000.000 ₫+)
            if (maxVal >= maxAllowed) {
                maxText = maxText + '+';
            }
            label.textContent = window.fmtPrice(minVal) + ' — ' + maxText;
        }

        // Cập nhật thanh màu xanh ở giữa 2 cục kéo
        if (fill) {
            let percentMin = (minVal / maxAllowed) * 100;
            let percentMax = (maxVal / maxAllowed) * 100;
            fill.style.left = percentMin + '%';
            fill.style.width = (percentMax - percentMin) + '%';
        }
    }

    // Gắn hàm cho giao diện máy tính và điện thoại để gọi dễ dàng ở file HTML (oninput)
    window.updatePriceLabel = function() {
        syncDualRange('minPrice', 'maxPrice', 'priceLabel', 'priceRangeFill');
    };
    window.updatePriceLabelMobile = function() {
        syncDualRange('minPriceMobile', 'maxPriceMobile', 'priceLabelMobile', 'priceRangeFillMobile');
    };

    // 4. Hàm xử lý logic cho các ô checkbox danh mục
    function initCatCheckboxes(groupSelector) {
        let allCb = document.querySelector(groupSelector + '.cat-all');
        let specificCbs = document.querySelectorAll(groupSelector + ':not(.cat-all)');
        
        if (!allCb || specificCbs.length === 0) return;

        // Nếu người dùng tích vào ô "Tất cả", tự động bỏ chọn các ô khác
        allCb.addEventListener('change', function() {
            if (allCb.checked) {
                specificCbs.forEach(function(cb) {
                    cb.checked = false;
                });
            }
        });

        // Nếu người dùng tích vào một ô riêng lẻ, tự động bỏ chọn ô "Tất cả"
        specificCbs.forEach(function(cb) {
            cb.addEventListener('change', function() {
                if (cb.checked) {
                    allCb.checked = false;
                }
                
                // Nếu tất cả ô riêng lẻ đều bị bỏ chọn, thì tự động tích lại vào ô "Tất cả"
                let isAnyChecked = Array.from(specificCbs).some(function(item) {
                    return item.checked;
                });
                
                if (!isAnyChecked) {
                    allCb.checked = true;
                }
            });
        });
    }

    // 5. Hàm cập nhật màu sắc và chữ cho bộ lọc Đánh giá (Số sao)
    function updateStarUI(row, val, resetBtn, persist) {
        // Lưu lại giá trị nếu cần (khi click)
        if (persist) {
            row.dataset.selected = val || '';
            let form = row.closest('form');
            if (form) {
                let hiddenInput = form.querySelector('input[name="minRating"]');
                if (hiddenInput) {
                    hiddenInput.value = val || '';
                }
            }
            // Hiện/Ẩn nút "Xóa bộ lọc sao"
            if (resetBtn) {
                if (val > 0) {
                    resetBtn.classList.add('visible');
                } else {
                    resetBtn.classList.remove('visible');
                }
            }
        }
        
        // Cập nhật màu vàng cho ngôi sao
        let starButtons = row.querySelectorAll('.filter-star-btn');
        starButtons.forEach(function(btn, index) {
            let icon = btn.querySelector('i');
            if (index < val) {
                // Sáng sao (từ 1 đến giá trị val)
                icon.className = 'bi bi-star-fill';
                btn.classList.add('lit');
            } else {
                // Tắt sao
                icon.className = 'bi bi-star';
                btn.classList.remove('lit');
            }
        });

        // Cập nhật chữ hiển thị (ví dụ: "4 sao trở lên")
        let label = row.querySelector('.filter-star-label');
        if (label) {
            if (!val || val === 0) {
                label.textContent = 'Tất cả';
            } else if (val === 5) {
                label.textContent = '5 sao';
            } else {
                label.textContent = val + ' sao trở lên';
            }
        }
    }

    // 6. Chạy các hàm khởi tạo sau khi trang web đã tải xong toàn bộ HTML
    document.addEventListener('DOMContentLoaded', function() {
        // Khởi tạo thanh giá
        window.updatePriceLabel();
        window.updatePriceLabelMobile();

        // Khởi tạo checkbox danh mục
        initCatCheckboxes('.cat-filter');
        initCatCheckboxes('.cat-filter-m');

        // Gắn sự kiện (hover, click) cho từng hàng ngôi sao
        let starRows = document.querySelectorAll('.star-filter-row');
        starRows.forEach(function(row) {
            let initVal = parseInt(row.dataset.selected) || 0;
            let resetBtn = row.nextElementSibling;
            
            // Chạy giao diện mặc định lúc mới tải trang
            updateStarUI(row, initVal, resetBtn, true);

            let starButtons = row.querySelectorAll('.filter-star-btn');
            starButtons.forEach(function(btn) {
                // Sự kiện khi chuột lướt vào ngôi sao
                btn.addEventListener('mouseenter', function() {
                    let hoverVal = parseInt(btn.dataset.val);
                    updateStarUI(row, hoverVal, null, false);
                });

                // Sự kiện khi chuột rời khỏi ngôi sao (trả lại trạng thái đã chọn)
                btn.addEventListener('mouseleave', function() {
                    let currentVal = parseInt(row.dataset.selected) || 0;
                    updateStarUI(row, currentVal, null, false);
                });

                // Sự kiện khi bấm chọn ngôi sao
                btn.addEventListener('click', function() {
                    let clickVal = parseInt(btn.dataset.val);
                    let currentVal = parseInt(row.dataset.selected) || 0;
                    
                    // Nếu bấm lại vào số sao đang chọn, thì hủy chọn (về 0)
                    let nextVal = (clickVal === currentVal) ? 0 : clickVal;
                    
                    updateStarUI(row, nextVal, resetBtn, true);
                });
            });

            // Sự kiện nút Hủy (Xóa bộ lọc sao)
            if (resetBtn) {
                resetBtn.addEventListener('click', function() {
                    updateStarUI(row, 0, resetBtn, true);
                });
            }
        });

        // 7. Gắn sự kiện khi thay đổi khung Sắp xếp (Sort by)
        let sortSelect = document.getElementById('sortSelect');
        if (sortSelect) {
            sortSelect.addEventListener('change', function() {
                // Tải lại trang với tham số sortBy mới
                let url = new URL(window.location.href);
                url.searchParams.set('sortBy', this.value);
                url.searchParams.delete('page'); // Khi sắp xếp lại thì quay về trang 1
                window.location.href = url.toString();
            });
        }
    });
})();
