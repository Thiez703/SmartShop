/** 
 * cartApi.js — File chứa các hàm gọi API giỏ hàng dùng chung cho toàn bộ website
 * (Ví dụ: Thêm vào giỏ, cập nhật số lượng, xóa khỏi giỏ...)
 */
var CartAPI = (function () {
    'use strict';

    // Đọc đường dẫn gốc của website từ thẻ <meta name="ctx"> (Ví dụ: "/SmartShop")
    var ctx = (document.querySelector('meta[name="ctx"]') || {}).content || '';

    // 1. Hàm dùng chung để gửi yêu cầu (POST) lên Server
    function post(params) {
        return fetch(ctx + '/cart', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
                'X-Requested-With': 'XMLHttpRequest' // Báo cho Server biết đây là gọi bằng AJAX (bầm ngầm)
            },
            // Chuyển đổi dữ liệu thành dạng chuỗi query (VD: action=add&productId=1)
            body: new URLSearchParams(params).toString()
        });
    }

    // 2. Hàm lấy tổng số lượng đồ trong giỏ và cập nhật cục màu đỏ (Badge) ở góc trên màn hình
    function refreshBadge() {
        // Gửi yêu cầu lấy số lượng
        fetch(ctx + '/cart?action=count')
            .then(function (response) { return response.json(); }) // Dịch dữ liệu trả về sang JSON
            .then(function (data) {
                var badge = document.getElementById('cartCount');
                if (!badge) return; // Nếu không tìm thấy cục badge thì thôi
                
                if (data.count > 0) {
                    // Nếu có hàng trong giỏ thì hiện số lượng lên
                    badge.textContent = data.count;
                    badge.classList.remove('d-none'); // Xóa class ẩn (d-none)
                } else {
                    // Nếu giỏ trống thì ẩn cục đỏ đi
                    badge.classList.add('d-none');
                }
            })
            .catch(function (e) { console.error('Lỗi khi cập nhật giỏ hàng:', e); });
    }

    // 3. Hàm Thêm 1 sản phẩm vào giỏ hàng
    function addItem(productId, quantity) {
        // Gửi yêu cầu với hành động (action) là 'add'
        return post({ action: 'add', productId: productId, quantity: quantity || 1 })
            .then(function (r) {
                // Nếu Server yêu cầu chuyển trang (Ví dụ: bắt đăng nhập)
                if (r.redirected) {
                    window.location.href = r.url;
                    return { ok: false, redirected: true };
                }
                
                // Nếu thêm thành công
                if (r.ok) {
                    refreshBadge(); // Tính lại số hiển thị ở cục đỏ
                    return { ok: true };
                }
                
                // Nếu Server báo lỗi nhưng không chuyển trang
                return r.json()
                    .then(function (data) {
                        return { ok: false, error: data.error || 'Không thể thêm vào giỏ hàng' };
                    })
                    .catch(function () {
                        return { ok: false, error: 'Không thể thêm vào giỏ hàng' };
                    });
            });
    }

    // 4. Hàm Cập nhật số lượng của 1 món trong giỏ (Dùng khi bấm nút + / - ở trang Giỏ hàng)
    function updateItem(cartItemId, quantity) {
        return post({ action: 'update', cartItemId: cartItemId, quantity: quantity })
            .then(function (r) {
                if (r.redirected) { window.location.href = r.url; return r; }
                if (r.ok) refreshBadge();
                return r;
            });
    }

    // 5. Hàm Xóa 1 món đồ khỏi giỏ hàng
    function removeItem(cartItemId) {
        return post({ action: 'remove', cartItemId: cartItemId })
            .then(function (r) {
                if (r.redirected) { window.location.href = r.url; return r; }
                if (r.ok) refreshBadge();
                return r;
            });
    }

    // 6. Nút "Mua ngay": Thêm vào giỏ xong tự động bay thẳng tới trang Thanh Toán (Checkout)
    function buyNow(productId, quantity) {
        // Tạo một form ảo ngầm trong code
        var form = document.createElement('form');
        form.method = 'POST';
        form.action = ctx + '/cart';

        // Đổ thông tin món đồ vào form
        var fields = { action: 'add', productId: productId, quantity: quantity || 1, redirect: '/checkout' };
        Object.keys(fields).forEach(function (name) {
            var inp   = document.createElement('input');
            inp.type  = 'hidden';
            inp.name  = name;
            inp.value = fields[name];
            form.appendChild(inp);
        });

        // Đẩy form ra HTML và cho nó tự động nộp (Submit)
        document.body.appendChild(form);
        form.submit();
    }

    // Xuất các hàm này ra ngoài để các file giao diện (HTML) có thể gọi được
    return {
        addItem:      addItem,
        updateItem:   updateItem,
        removeItem:   removeItem,
        refreshBadge: refreshBadge,
        buyNow:       buyNow
    };
})();
