// 1. Chức năng Checkbox "Chọn tất cả"
function toggleAll(masterCb) {
    // Tìm tất cả các ô checkbox của từng sản phẩm
    let itemCheckboxes = document.querySelectorAll('.item-check');
    
    itemCheckboxes.forEach(function(cb) {
        // Đặt trạng thái của từng ô giống hệt ô "Chọn tất cả"
        cb.checked = masterCb.checked;
    });
    
    // Tính lại tổng tiền sau khi chọn/bỏ chọn
    recalcTotal();
}

// Gắn sự kiện: Nếu người dùng bấm vào từng ô checkbox nhỏ
let itemCheckboxes = document.querySelectorAll('.item-check');
itemCheckboxes.forEach(function(cb) {
    cb.addEventListener('change', function() {
        let allCount = document.querySelectorAll('.item-check').length;
        let checkedCount = document.querySelectorAll('.item-check:checked').length;
        let masterCb = document.getElementById('checkAll');
        
        // Nếu số lượng ô được tích BẰNG tổng số lượng ô thì tích ô "Tất cả"
        if (masterCb) {
            masterCb.checked = (allCount === checkedCount);
        }
        
        // Tính lại tổng tiền
        recalcTotal();
    });
});

// 2. Chức năng Tăng / Giảm số lượng (+ / -)
function changeCartQty(btn, delta) {
    // Tìm thẻ ô nhập số lượng nằm gần nút bấm nhất
    let input = btn.closest('.qty-control').querySelector('.qty-input-sm');
    let currentValue = parseInt(input.value) + delta;
    
    // Giới hạn không cho mua dưới 1 và trên 99 sản phẩm
    if (currentValue < 1) currentValue = 1;
    if (currentValue > 99) currentValue = 99;
    
    // Gán giá trị mới vào ô nhập
    input.value = currentValue;
    
    // Cập nhật lại cột "Thành tiền" của sản phẩm đó
    updateItemSubtotal(input);
    // Gửi yêu cầu cập nhật lên Server (chờ 0.5s để tránh gửi liên tục)
    debouncedUpdate(input.dataset.itemId, currentValue);
}

// Sự kiện khi người dùng gõ số trực tiếp vào ô số lượng
let qtyInputs = document.querySelectorAll('.qty-input-sm');
qtyInputs.forEach(function(input) {
    input.addEventListener('change', function() {
        let currentValue = parseInt(this.value) || 1; // Nếu gõ chữ bậy bạ thì tự trả về 1
        
        if (currentValue < 1) currentValue = 1;
        if (currentValue > 99) currentValue = 99;
        
        this.value = currentValue;
        
        updateItemSubtotal(this);
        debouncedUpdate(this.dataset.itemId, currentValue);
    });
});

// 3. Tính "Thành tiền" cho TỪNG sản phẩm (Giá x Số lượng)
function updateItemSubtotal(input) {
    let row = input.closest('.cart-item');
    let price = parseFloat(row.dataset.price); // Lấy giá từ data-price
    let qty = parseInt(input.value);
    
    let subtotalEl = row.querySelector('.cart-subtotal');
    subtotalEl.textContent = formatVND(price * qty); // In ra màn hình
    
    // Sau khi dòng này thay đổi thì phải tính lại Tổng hóa đơn
    recalcTotal();
}

// 4. Tính "Tổng tiền" của TOÀN BỘ GIỎ HÀNG
function recalcTotal() {
    let total = 0;
    let count = 0; // Số lượng món đồ đã tick chọn
    
    let cartRows = document.querySelectorAll('.cart-item');
    cartRows.forEach(function(row) {
        let cb = row.querySelector('input[name="selectedItems"]');
        // Nếu ô checkbox của sản phẩm này chưa được tích chọn -> Bỏ qua không cộng tiền
        if (cb && !cb.checked) {
            return;
        }
        
        let price = parseFloat(row.dataset.price);
        let qty = parseInt(row.querySelector('.qty-input-sm').value);
        
        total += (price * qty);
        count++; // Tăng biến đếm số sản phẩm được chọn lên 1
    });

    // In Tổng tiền ra giao diện
    let subtotalEl = document.querySelector('.summary-subtotal-val');
    let totalEl = document.querySelector('.summary-total-val');
    let countEl = document.querySelector('.count');
    let countLabelEl = document.querySelector('.summary-count-label');

    if (subtotalEl) subtotalEl.textContent = formatVND(total);
    if (totalEl) totalEl.textContent = formatVND(total);
    if (countEl) countEl.textContent = count;
    if (countLabelEl) countLabelEl.textContent = 'Tạm tính (' + count + ' sản phẩm)';
}

// Hàm format tiền tệ (Ví dụ: 100000 -> 100.000₫)
function formatVND(val) {
    return Math.round(val).toLocaleString('vi-VN') + '₫';
}

// 5. Gửi lên Server để lưu trữ số lượng (Dùng Debounce để chống spam)
let updateTimers = {}; // Lưu trữ bộ đếm thời gian
function debouncedUpdate(itemId, qty) {
    // Hủy lệnh gửi cũ nếu người dùng đang bấm liên tục
    clearTimeout(updateTimers[itemId]);
    
    // Đợi 0.5s (500ms) sau khi người dùng ngừng bấm thì mới gửi lên Server
    updateTimers[itemId] = setTimeout(function() {
        CartAPI.updateItem(itemId, qty);
    }, 500);
}

// 6. Chức năng Xóa sản phẩm khỏi giỏ hàng
let deleteBtns = document.querySelectorAll('.btn-delete');
deleteBtns.forEach(function(btn) {
    btn.addEventListener('click', function() {
        // Hiện thông báo hỏi xem có chắc chắn xóa không
        if (!confirm('Xóa sản phẩm khỏi giỏ hàng?')) {
            return;
        }

        let itemId = this.dataset.itemId;
        let row = this.closest('.cart-item');

        // Gọi API xóa trên Server
        CartAPI.removeItem(itemId).then(function() {
            // Tạo hiệu ứng mờ dần cho đẹp
            row.style.transition = 'opacity 0.2s';
            row.style.opacity = '0';
            
            // Chờ 0.2s cho hiệu ứng chạy xong rồi mới xóa dòng HTML
            setTimeout(function() {
                row.remove();
                recalcTotal(); // Tính lại tổng tiền
                
                // Nếu giỏ hàng trống trơn thì tải lại trang web để hiện thông báo "Giỏ hàng trống"
                let remainingItems = document.querySelectorAll('.cart-item').length;
                if (remainingItems === 0) {
                    location.reload();
                }
            }, 200);
        });
    });
});
