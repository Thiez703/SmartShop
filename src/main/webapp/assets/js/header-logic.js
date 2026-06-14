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
                    '<div class="mc-item-thumb">' +
                    '<img src="' + ctx + item.imageUrl + '" ' +
                    'onerror="this.src=\'' + ctx + '/assets/images/no-image.png\'" ' +
                    'alt="" class="mc-item-img"></div>' +
                    '<div class="flex-grow-1 overflow-hidden">' +
                    '<div class="mc-item-name">' + item.productName + '</div>' +
                    '<div class="mc-item-meta">x' + item.quantity +
                    ' · ' + item.price.toLocaleString('vi-VN') + ' ₫</div>' +
                    '</div></div>';
            });
            if (data.items.length > 3) {
                html += '<p class="mc-more">+' + (data.items.length - 3) + ' sản phẩm khác</p>';
            }
            html += '<div class="mc-footer">' +
                '<span class="mc-footer-label">Tổng cộng</span>' +
                '<span class="mc-footer-total">' +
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
        list.innerHTML = '<div class="notif-dd-status">Đang tải...</div>';
        
        fetch(ctx + '/notifications?action=list')
            .then(function(r) { return r.json(); })
            .then(function(data) {
                updateBadge(data.unread);
                renderNotifList(data.notifications);
            })
            .catch(function() {
                list.innerHTML = '<div class="notif-dd-status">Không thể tải thông báo.</div>';
            });
    }

    function renderNotifList(items) {
        var container = document.getElementById('notifList');
        if (!container) return;
        if (!items || items.length === 0) {
            container.innerHTML =
                '<div class="notif-dd-empty">' +
                '<i class="bi bi-bell-slash notif-dd-empty-icon"></i>' +
                '<span>Chưa có thông báo nào</span></div>';
            return;
        }
        var html = '';
        items.forEach(function(n) {
            var icon       = getNotifIcon(n.type);
            var unreadCls  = n.isRead ? '' : ' unread';
            var dot        = n.isRead ? '' : '<span class="notif-dd-dot"></span>';
            html +=
                '<div class="notif-item-row' + unreadCls + '" data-id="' + n.id + '" data-link="' + n.link + '">' +
                '<div class="notif-dd-icon">' + icon + '</div>' +
                '<div class="notif-dd-body">' +
                '<div class="notif-dd-title">' + escHtml(n.title) + '</div>' +
                '<div class="notif-dd-msg">' + escHtml(n.message) + '</div>' +
                '<div class="notif-dd-time">' + formatNotifTime(n.createdAt) + '</div>' +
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