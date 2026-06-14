/**
 * cartApi.js — API giỏ hàng dùng chung cho toàn bộ app
 * Include vào footer.jsp trước main.js; sẵn sàng dùng trên mọi trang.
 */
var CartAPI = (function () {
    'use strict';

    var ctx = (document.querySelector('meta[name="ctx"]') || {}).content || '';

    /* ── Gửi POST tới /cart ─────────────────────────────────────── */
    function post(params) {
        return fetch(ctx + '/cart', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
                'X-Requested-With': 'XMLHttpRequest'
            },
            body: new URLSearchParams(params).toString()
        });
    }

    /* ── Cập nhật badge giỏ hàng từ server ─────────────────────── */
    function refreshBadge() {
        fetch(ctx + '/cart?action=count')
            .then(function (r) { return r.json(); })
            .then(function (data) {
                var badge = document.getElementById('cartCount');
                if (!badge) return;
                if (data.count > 0) {
                    badge.textContent = data.count;
                    badge.style.display = '';
                } else {
                    badge.style.display = 'none';
                }
            })
            .catch(function () {});
    }

    /* ── Thêm sản phẩm vào giỏ ─────────────────────────────────── */
    function addItem(productId, quantity) {
        return post({ action: 'add', productId: productId, quantity: quantity || 1 })
            .then(function (r) {
                if (r.redirected) {
                    window.location.href = r.url;
                    return { ok: false, redirected: true };
                }
                if (r.ok) {
                    refreshBadge();
                    return { ok: true };
                }
                return r.json().then(function (data) {
                    return { ok: false, error: data.error || 'Không thể thêm vào giỏ hàng' };
                }).catch(function () {
                    return { ok: false, error: 'Không thể thêm vào giỏ hàng' };
                });
            });
    }

    /* ── Cập nhật số lượng ──────────────────────────────────────── */
    function updateItem(cartItemId, quantity) {
        return post({ action: 'update', cartItemId: cartItemId, quantity: quantity })
            .then(function (r) {
                if (r.redirected) {
                    window.location.href = r.url;
                    return r;
                }
                if (r.ok) refreshBadge();
                return r;
            });
    }

    /* ── Xóa item khỏi giỏ ─────────────────────────────────────── */
    function removeItem(cartItemId) {
        return post({ action: 'remove', cartItemId: cartItemId })
            .then(function (r) {
                if (r.redirected) {
                    window.location.href = r.url;
                    return r;
                }
                if (r.ok) refreshBadge();
                return r;
            });
    }

    /* ── Mua ngay: thêm vào giỏ rồi chuyển sang checkout ──────── */
    function buyNow(productId, quantity) {
        var form = document.createElement('form');
        form.method = 'POST';
        form.action = ctx + '/cart';
        var fields = { action: 'add', productId: productId, quantity: quantity || 1, redirect: '/checkout' };
        Object.keys(fields).forEach(function (name) {
            var inp = document.createElement('input');
            inp.type = 'hidden';
            inp.name = name;
            inp.value = fields[name];
            form.appendChild(inp);
        });
        document.body.appendChild(form);
        form.submit();
    }

    return {
        addItem:      addItem,
        updateItem:   updateItem,
        removeItem:   removeItem,
        refreshBadge: refreshBadge,
        buyNow:       buyNow
    };
})();
