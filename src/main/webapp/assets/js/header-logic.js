(function() {
    'use strict';
    var ctx = (document.querySelector('meta[name="ctx"]') || {content: ''}).content;

    // ── Mini Cart Logic ──────────────────────────────────────────
    var cartWrapper = document.querySelector('.cart-wrapper');
    if (cartWrapper) {
        cartWrapper.addEventListener('mouseenter', function() {
            loadMiniCart();
        });
    }

    function loadMiniCart() {
        fetch(ctx + '/cart?action=preview')
        .then(function(r) { return r.json(); })
        .then(function(data) {
            var c = document.getElementById('miniCartContent');
            if (!c) return;
            if (!data.items || data.items.length === 0) {
                c.innerHTML = '<div class="mini-cart-empty">' +
                    '<i class="bi bi-cart-x empty-icon"></i>Giỏ hàng đang trống</div>';
                return;
            }
            var html = '';
            data.items.slice(0, 3).forEach(function(item) {
                html += '<div class="d-flex gap-2 mb-2 align-items-center">' +
                    '<div style="width:44px;height:44px;border-radius:6px;overflow:hidden;background:#f0f0f0;flex-shrink:0">' +
                    '<img src="' + ctx + item.imageUrl + '" ' +
                    'onerror="this.src=\'' + ctx + '/assets/images/no-image.png\'" ' +
                    'alt="" style="width:100%;height:100%;object-fit:cover"></div>' +
                    '<div class="flex-grow-1 overflow-hidden">' +
                    '<div style="font-size:12px;font-weight:500;white-space:nowrap;overflow:hidden;text-overflow:ellipsis">' + item.productName + '</div>' +
                    '<div style="font-size:11px;color:#F37021;font-weight:700">x' + item.quantity +
                    ' · ' + item.price.toLocaleString('vi-VN') + ' ₫</div>' +
                    '</div></div>';
            });
            if (data.items.length > 3) {
                html += '<p style="font-size:12px;color:#757575;text-align:center;margin:4px 0">+' +
                    (data.items.length - 3) + ' sản phẩm khác</p>';
            }
            html += '<div style="border-top:1px solid #eee;margin-top:6px;padding-top:6px;' +
                'display:flex;justify-content:space-between;font-size:12px">' +
                '<span style="color:#757575">Tổng cộng</span>' +
                '<span style="font-weight:700;color:#F37021">' +
                data.total.toLocaleString('vi-VN') + ' ₫</span></div>';
            c.innerHTML = html;
        })
        .catch(function() {
            var c = document.getElementById('miniCartContent');
            if (c) c.innerHTML = '<div class="mini-cart-empty">' +
                '<i class="bi bi-cart-x empty-icon"></i>Không thể tải</div>';
        });
    }

    // ── Notification Logic ───────────────────────────────────────
    var notifBtn = document.getElementById('notifBtn');
    var notifDropdown = document.getElementById('notifDropdown');
    var markAllBtn = document.getElementById('markAllBtn');

    if (notifBtn && notifDropdown) {
        notifBtn.addEventListener('click', function(e) {
            e.stopPropagation();
            var isOpen = notifDropdown.style.display === 'block';
            notifDropdown.style.display = isOpen ? 'none' : 'block';
            if (!isOpen) loadNotifications();
        });

        document.addEventListener('click', function(e) {
            if (!notifDropdown.contains(e.target) && e.target !== notifBtn) {
                notifDropdown.style.display = 'none';
            }
        });

        if (markAllBtn) {
            markAllBtn.addEventListener('click', function() {
                fetch(ctx + '/notifications', {
                    method: 'POST',
                    headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                    body: 'action=markAll'
                }).then(function() {
                    loadNotifications();
                    updateBadge(0);
                });
            });
        }
    }

    function loadNotifications() {
        var list = document.getElementById('notifList');
        if (!list) return;
        list.innerHTML = '<div style="text-align:center;padding:24px;color:#999;font-size:13px;">Đang tải...</div>';
        
        fetch(ctx + '/notifications?action=list')
            .then(function(r) { return r.json(); })
            .then(function(data) {
                updateBadge(data.unread);
                renderNotifList(data.notifications);
            })
            .catch(function() {
                list.innerHTML = '<div style="text-align:center;padding:24px;color:#999;font-size:13px;">Không thể tải thông báo.</div>';
            });
    }

    function renderNotifList(items) {
        var container = document.getElementById('notifList');
        if (!container) return;
        if (!items || items.length === 0) {
            container.innerHTML =
                '<div style="text-align:center;padding:32px 16px;color:#999;">' +
                '<i class="bi bi-bell-slash" style="font-size:2rem;display:block;margin-bottom:8px;"></i>' +
                '<span style="font-size:13px;">Chưa có thông báo nào</span></div>';
            return;
        }
        var html = '';
        items.forEach(function(n) {
            var icon = getNotifIcon(n.type);
            var bg   = n.isRead ? '#fff' : '#FFF8F5';
            var dot  = n.isRead ? '' :
                '<span style="width:8px;height:8px;border-radius:50%;background:#F37021;flex-shrink:0;margin-top:6px;"></span>';
            html +=
                '<div class="notif-item-row" data-id="' + n.id + '" data-link="' + n.link + '" ' +
                'style="display:flex;gap:10px;padding:12px 16px;cursor:pointer;' +
                'border-bottom:1px solid #f5f5f5;background:' + bg + ';transition:background .15s;">' +
                '<div style="width:36px;height:36px;border-radius:50%;background:#FFF0E6;' +
                'display:flex;align-items:center;justify-content:center;flex-shrink:0;font-size:16px;">' + icon + '</div>' +
                '<div style="flex:1;min-width:0;">' +
                '<div style="font-size:13px;font-weight:' + (n.isRead ? '400' : '600') + ';color:#222;margin-bottom:2px;">' + escHtml(n.title) + '</div>' +
                '<div style="font-size:12px;color:#666;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;">' + escHtml(n.message) + '</div>' +
                '<div style="font-size:11px;color:#999;margin-top:3px;">' + formatNotifTime(n.createdAt) + '</div>' +
                '</div>' + dot + '</div>';
        });
        container.innerHTML = html;

        container.querySelectorAll('.notif-item-row').forEach(function(el) {
            el.addEventListener('click', function() {
                var id   = this.dataset.id;
                var link = this.dataset.link;
                fetch(ctx + '/notifications', {
                    method: 'POST',
                    headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                    body: 'action=markRead&id=' + id
                });
                notifDropdown.style.display = 'none';
                if (link) window.location.href = ctx + link;
            });
        });
    }

    function getNotifIcon(type) {
        var map = {'ORDER_PLACED':'🛒','ORDER_CONFIRMED':'✅','ORDER_SHIPPING':'🚚','ORDER_DELIVERED':'📦','ORDER_CANCELLED':'❌','NEW_ORDER_ADMIN':'🔔'};
        return map[type] || '🔔';
    }

    function updateBadge(count) {
        var badge = document.getElementById('notifBadge');
        if (!badge) return;
        if (count > 0) {
            badge.textContent = count > 99 ? '99+' : count;
            badge.classList.remove('d-none');
        } else {
            badge.classList.add('d-none');
        }
    }

    function formatNotifTime(dateStr) {
        try {
            var d    = new Date(dateStr.replace('T', ' '));
            var diff = Math.floor((Date.now() - d) / 1000);
            if (diff < 60)    return 'Vừa xong';
            if (diff < 3600)  return Math.floor(diff / 60) + ' phút trước';
            if (diff < 86400) return Math.floor(diff / 3600) + ' giờ trước';
            return Math.floor(diff / 86400) + ' ngày trước';
        } catch(e) { return ''; }
    }

    function escHtml(s) {
        if (!s) return '';
        return s.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
    }
})();