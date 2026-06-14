<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="admin-topbar">
    <div class="topbar-title">
        <i class="${topbarIcon} me-2 text-primary"></i>${topbarTitle}
    </div>
    <div class="topbar-actions">
        <!-- Ngày tháng -->
        <span class="topbar-date d-none d-md-inline-block me-3">
            <i class="bi bi-calendar3 me-1"></i>
            <jsp:useBean id="now" class="java.util.Date" />
            <fmt:formatDate value="${now}" pattern="dd/MM/yyyy" />
        </span>

        <!-- Chuông thông báo -->
        <div style="position:relative; display: inline-block;">
            <button class="btn-notif" id="adminNotifBtn" 
                    style="position:relative; border:none; background:none; padding:8px; cursor:pointer; color: #555;">
                <i class="bi bi-bell" style="font-size: 1.25rem;"></i>
                <span class="badge rounded-pill bg-danger d-none" id="adminNotifBadge" 
                      style="position:absolute; top:4px; right:4px; font-size:10px; padding: 4px 6px;">0</span>
            </button>

            <!-- Dropdown Thông báo -->
            <div id="adminNotifDropdown" style="
                    display:none; position:absolute; right:0; top:calc(100% + 10px); 
                    width:340px; max-height:450px; overflow-y:auto; 
                    background:#fff; border-radius:12px; 
                    box-shadow:0 4px 24px rgba(0,0,0,.15); 
                    z-index:1100; border:1px solid #eee;">
                
                <div style="padding:12px 16px; border-bottom:1px solid #f0f0f0; display:flex; justify-content:space-between; align-items:center; position:sticky; top:0; background:#fff; z-index:1;">
                    <span style="font-weight:700; font-size:14px; color: #333;">Thông báo hệ thống</span>
                    <button id="adminMarkAllBtn" style="background:none; border:none; color:#F37021; font-size:12px; cursor:pointer; font-weight:600; padding:0;">Đánh dấu tất cả đã đọc</button>
                </div>
                
                <div id="adminNotifList">
                    <div style="text-align:center; padding:30px; color:#999; font-size:13px;">Đang tải...</div>
                </div>
            </div>
        </div>

        <c:if test="${not empty topbarExtra}">
            <div class="ms-2">
                ${topbarExtra}
            </div>
        </c:if>
    </div>
</div>

<script>
(function() {
    var ctx = '${pageContext.request.contextPath}';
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
</script>
