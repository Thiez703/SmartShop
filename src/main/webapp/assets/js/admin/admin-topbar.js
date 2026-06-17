(function() {
    'use strict';
    var ctx = window.__adminCtx || (document.querySelector('meta[name="ctx"]') || {content: ''}).content;
    var btn = document.getElementById('adminNotifBtn');
    var dropdown = document.getElementById('adminNotifDropdown');
    var badge = document.getElementById('adminNotifBadge');
    var list = document.getElementById('adminNotifList');
    var markAllBtn = document.getElementById('adminMarkAllBtn');

    if (!btn || !dropdown) return;

    // Toggle dropdown
    btn.addEventListener('click', function(e) {
        e.stopPropagation();
        var isOpen = dropdown.style.display === 'block';
        dropdown.style.display = isOpen ? 'none' : 'block';
        if (!isOpen) loadNotifications();
    });

    document.addEventListener('click', function(e) {
        if (!dropdown.contains(e.target) && e.target !== btn) {
            dropdown.style.display = 'none';
        }
    });

    // Load badge count ngay khi trang web sẵn sàng
    function updateBadgeCount() {
        fetch(ctx + '/notifications?action=list')
            .then(function(r) { return r.json(); })
            .then(function(data) {
                if (data.unread > 0) {
                    badge.textContent = data.unread > 99 ? '99+' : data.unread;
                    badge.classList.remove('d-none');
                } else {
                    badge.classList.add('d-none');
                }
            }).catch(function() {});
    }
    updateBadgeCount();
    setInterval(updateBadgeCount, 60000); // Cập nhật mỗi phút

    function loadNotifications() {
        list.innerHTML = '<div class="notif-item-status">Đang tải...</div>';
        fetch(ctx + '/notifications?action=list')
            .then(function(r) { return r.json(); })
            .then(function(data) {
                renderList(data.notifications);
            })
            .catch(function() {
                list.innerHTML = '<div class="notif-item-status">Lỗi tải thông báo.</div>';
            });
    }

    function renderList(items) {
        if (!items || items.length === 0) {
            list.innerHTML = '<div class="notif-item-empty">' +
                '<i class="bi bi-bell-slash"></i>' +
                '<span>Chưa có thông báo nào</span></div>';
            return;
        }
        var html = '';
        items.forEach(function(n) {
            var icon      = getIcon(n.type);
            var unreadCls = n.isRead ? '' : ' unread';
            var dot       = n.isRead ? '' : '<span class="notif-item-dot"></span>';
            html += '<div class="notif-item' + unreadCls + '" data-id="' + n.id + '" data-link="' + n.link + '">' +
                '<div class="notif-item-icon">' + icon + '</div>' +
                '<div class="notif-item-body">' +
                '<div class="notif-item-title">' + escHtml(n.title) + '</div>' +
                '<div class="notif-item-msg">' + escHtml(n.message) + '</div>' +
                '<div class="notif-item-time">' + formatTime(n.createdAt) + '</div>' +
                '</div>' + dot + '</div>';
        });
        list.innerHTML = html;

        list.querySelectorAll('.notif-item').forEach(function(el) {
            el.addEventListener('click', function() {
                var id = this.dataset.id;
                var link = this.dataset.link;
                fetch(ctx + '/notifications', {
                    method: 'POST',
                    headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                    body: 'action=markRead&id=' + id
                }).then(function() {
                    if (link) window.location.href = ctx + link;
                    else dropdown.style.display = 'none';
                });
            });
        });
    }

    if (markAllBtn) {
        markAllBtn.addEventListener('click', function() {
            fetch(ctx + '/notifications', {
                method: 'POST',
                headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: 'action=markAll'
            }).then(function() {
                loadNotifications();
                badge.classList.add('d-none');
            });
        });
    }

    function escHtml(s) {
        if (!s) return '';
        return s.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
    }

    function getIcon(type) {
        var map = {'ORDER_PLACED':'🛒','ORDER_CONFIRMED':'✅','ORDER_SHIPPING':'🚚','ORDER_DELIVERED':'📦','ORDER_CANCELLED':'❌','NEW_ORDER_ADMIN':'🔔'};
        return map[type] || '🔔';
    }

    function formatTime(dateStr) {
        try {
            var d = new Date(dateStr.replace('T', ' '));
            var diff = Math.floor((Date.now() - d) / 1000);
            if (diff < 60) return 'Vừa xong';
            if (diff < 3600) return Math.floor(diff / 60) + ' phút trước';
            if (diff < 86400) return Math.floor(diff / 3600) + ' giờ trước';
            return Math.floor(diff / 86400) + ' ngày trước';
        } catch(e) { return ''; }
    }
})();