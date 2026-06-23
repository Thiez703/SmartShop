var CartAPI = (function () {
    'use strict';

    var ctx = (document.querySelector('meta[name="ctx"]') || {}).content || '';

    // Cập nhật số lượng trên icon giỏ hàng (Badge)
    function refreshBadge() {
        fetch(ctx + '/cart?action=count')
            .then(function (response) { return response.json(); })
            .then(function (data) {
                var badge = document.getElementById('cartCount');
                if (!badge) return;
                
                if (data.count > 0) {
                    badge.textContent = data.count;
                    badge.classList.remove('d-none');
                } else {
                    badge.classList.add('d-none');
                }
            })
            .catch(function (e) { console.error('Lỗi lấy số lượng giỏ hàng:', e); });
    }

    // Thêm sản phẩm vào giỏ
    function addItem(productId, quantity) {
        return fetch(ctx + '/cart', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
                'X-Requested-With': 'XMLHttpRequest'
            },
            body: new URLSearchParams({ action: 'add', productId: productId, quantity: quantity || 1 }).toString()
        }).then(function (r) {
            if (r.redirected) {
                window.location.href = r.url;
                return { ok: false, redirected: true };
            }
            if (r.ok) {
                refreshBadge();
                return { ok: true };
            }
            return r.json()
                .then(function (data) {
                    return { ok: false, error: data.error || 'Lỗi thêm giỏ hàng' };
                })
                .catch(function () {
                    return { ok: false, error: 'Lỗi thêm giỏ hàng' };
                });
        });
    }

    // Cập nhật số lượng của 1 món trong giỏ
    function updateItem(cartItemId, quantity) {
        return fetch(ctx + '/cart', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
                'X-Requested-With': 'XMLHttpRequest'
            },
            body: new URLSearchParams({ action: 'update', cartItemId: cartItemId, quantity: quantity }).toString()
        }).then(function (r) {
            if (r.redirected) { window.location.href = r.url; return r; }
            if (r.ok) refreshBadge();
            return r;
        });
    }

    // Xóa sản phẩm khỏi giỏ
    function removeItem(cartItemId) {
        return fetch(ctx + '/cart', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
                'X-Requested-With': 'XMLHttpRequest'
            },
            body: new URLSearchParams({ action: 'remove', cartItemId: cartItemId }).toString()
        }).then(function (r) {
            if (r.redirected) { window.location.href = r.url; return r; }
            if (r.ok) refreshBadge();
            return r;
        });
    }

    // Thêm vào giỏ và tự động chuyển sang trang Thanh Toán
    function buyNow(productId, quantity) {
        var form = document.createElement('form');
        form.method = 'POST';
        form.action = ctx + '/cart';

        var fields = { action: 'add', productId: productId, quantity: quantity || 1, redirect: '/checkout' };
        Object.keys(fields).forEach(function (name) {
            var inp   = document.createElement('input');
            inp.type  = 'hidden';
            inp.name  = name;
            inp.value = fields[name];
            form.appendChild(inp);
        });

        document.body.appendChild(form);
        form.submit();
    }

    // Xuất các hàm để sử dụng ở file khác
    return {
        addItem:      addItem,
        updateItem:   updateItem,
        removeItem:   removeItem,
        refreshBadge: refreshBadge,
        buyNow:       buyNow
    };
})();
