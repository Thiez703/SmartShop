/**
 * product-detail.js — Các chức năng tương tác trên trang Chi tiết sản phẩm
 */

// 1. Thu thập tất cả các hình ảnh nhỏ (thumbnails) bên dưới để làm bộ sưu tập ảnh
var imgs = Array.from(document.querySelectorAll('.gallery-thumb img')).map(function(img) {
    return img.src; // Trích xuất đường link ảnh
});
var currentImg = 0; // Vị trí ảnh đang được hiển thị ở khung lớn

// 2. Hàm đổi ảnh lớn khi người dùng bấm vào một ảnh nhỏ bên dưới
function setImg(idx, thumbEl) {
    if (imgs.length === 0) return; // Nếu sản phẩm không có ảnh nào thì bỏ qua
    
    currentImg = idx; // Cập nhật lại vị trí ảnh hiện tại
    
    // Đổi link của ảnh lớn thành link của ảnh vừa bấm
    document.getElementById('mainImg').src = imgs[idx];
    
    // Xóa viền đỏ (active) ở tất cả các ảnh nhỏ
    document.querySelectorAll('.gallery-thumb').forEach(function(t) { 
        t.classList.remove('active'); 
    });
    
    // Thêm viền đỏ vào ảnh nhỏ vừa được bấm
    thumbEl.classList.add('active');
}

// 3. Hàm đổi ảnh khi bấm nút mũi tên Trái / Phải trên ảnh lớn
function changeImg(dir) {
    if (imgs.length === 0) return;
    
    // Tính toán vị trí ảnh tiếp theo (Xoay vòng nếu tới cuối hoặc lùi quá đầu)
    var next = (currentImg + dir + imgs.length) % imgs.length;
    var thumbs = document.querySelectorAll('.gallery-thumb');
    
    // Gọi lại hàm setImg để đổi ảnh
    setImg(next, thumbs[next]);
}

// 4. Hàm Tăng / Giảm số lượng khi bấm nút (+) và (-)
function changeQty(delta) {
    var input = document.getElementById('qtyInput');
    var val = parseInt(input.value) + delta; // Cộng thêm (hoặc trừ đi) 1
    
    // Giới hạn số lượng (Mua ít nhất 1 cái, và tối đa 99 cái)
    if (val < 1) val = 1;
    var max = parseInt(input.max) || 99;
    if (val > max) val = max;
    
    // Cập nhật lại số lượng ra ô nhập
    input.value = val;
}

// 5. Tính năng "Thêm vào giỏ" không cần tải lại trang (Dùng AJAX/CartAPI)
(function () {
    // Tìm cái form "Thêm vào giỏ"
    var cartForm = document.querySelector('form[action$="/cart"]');
    if (!cartForm) return;

    // Bắt sự kiện khi người dùng bấm nút Submit (Thêm vào giỏ)
    cartForm.addEventListener('submit', function (e) {
        e.preventDefault(); // Chặn không cho trang web tải lại (load)
        
        var productId = cartForm.querySelector('[name="productId"]').value;
        var qty = parseInt((document.getElementById('qtyInput') || {}).value || '1');

        // Gọi API để lưu vào CSDL ngầm
        CartAPI.addItem(productId, qty).then(function (r) {
            if (!r || r.redirected) return;
            
            // Nếu Server báo lỗi
            if (!r.ok) {
                showToast(r.error || 'Không thể thêm vào giỏ hàng', '❌');
                return;
            }
            
            // Nếu thành công: Đổi chữ nút thành "Đã thêm vào giỏ" màu xanh
            var btn = cartForm.querySelector('.btn-add-to-cart');
            if (btn) {
                var orig = btn.innerHTML; // Lưu lại trạng thái gốc của nút
                btn.innerHTML = '<i class="bi bi-check-lg me-2"></i>Đã thêm vào giỏ';
                btn.disabled = true;      // Tạm khóa nút không cho bấm liên tục
                
                // Trả lại hình dáng cũ sau 1.5 giây
                setTimeout(function () { 
                    btn.innerHTML = orig; 
                    btn.disabled = false; 
                }, 1500);
            }
        });
    });
})();

// 6. Tính năng "Mua ngay"
function buyNow(productId) {
    // Lấy số lượng đang chọn
    var qty = parseInt((document.getElementById('qtyInput') || {}).value || '1');
    // Gọi hàm mua ngay: Lưu vào giỏ xong tự chuyển sang trang Thanh toán luôn
    CartAPI.buyNow(productId, qty);
}
