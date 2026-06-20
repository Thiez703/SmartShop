(function() {
    'use strict';
    var ctx = window.__adminCtx || (document.querySelector('meta[name="ctx"]') || {content: ''}).content;
    var badge = document.getElementById('adminNotifBadge');

    if (!badge) return;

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
})();