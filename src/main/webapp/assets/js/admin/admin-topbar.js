(function() {
    'use strict';
    var ctx = (document.querySelector('meta[name="ctx"]') || {content: ''}).content;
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
        list.innerHTML = '<div style="text-align:center; padding:30px; color:#999; font-size:13px;">Đang tải...</div>';
        fetch(ctx + '/notifications?action=list')
            .then(function(r) { return r.json(); })
            .then(function(data) {
                renderList(data.notifications);
            })
            .catch(function() {
                list.innerHTML = '<div style="text-align:center; padding:30px; color:#999; font-size:13px;">Lỗi tải thông báo.</div>';
            });
    }

    function renderList(items) {
        if (!items || items.length === 0) {
            list.innerHTML = '<div style="text-align:center; padding:40px 20px; color:#999;">' +
                '<i class="bi bi-bell-slash d-block mb-2" style="font-size:24px;"></i>' +
                '<span style="font-size:13px;">Chưa có thông báo nào</span></div>';
            return;
        }
        var html = '';
        items.forEach(function(n) {
            var icon = getIcon(n.type);
            var bg = n.isRead ? '#fff' : '#f8f9ff';
            var dot = n.isRead ? '' : '<span style="width:8px; height:8px; border-radius:50%; background:#F37021; margin-top:6px; flex-shrink:0;"></span>';
            
            html += '<div class="notif-item" data-id="' + n.id + '" data-link="' + n.link + '" ' +
                'style="display:flex; gap:12px; padding:12px 16px; cursor:pointer; border-bottom:1px solid #f8f8f8; background:' + bg + ';">' +
                '<div style="width:36px; height:36px; border-radius:50%; background:#eef2ff; display:flex; align-items:center; justify-content:center; flex-shrink:0;">' + icon + '</div>' +
                '<div style="flex:1; min-width:0;">' +
                '<div style="font-size:13px; font-weight:' + (n.isRead ? '500' : '700') + '; color:#333; margin-bottom:2px;">' + n.title + '</div>' +
                '<div style="font-size:12px; color:#666; white-space:nowrap; overflow:hidden; text-overflow:ellipsis;">' + n.message + '</div>' +
                '<div style="font-size:11px; color:#999; margin-top:4px;">' + formatTime(n.createdAt) + '</div>' +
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