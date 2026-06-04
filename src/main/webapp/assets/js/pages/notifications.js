(function () {
    'use strict';
    var ctx = (document.querySelector('meta[name="ctx"]') || {}).content || '';

    /* ── Click on item → mark read then navigate ── */
    document.querySelectorAll('.notif-item').forEach(function (item) {
        item.addEventListener('click', function () {
            var id   = item.dataset.id;
            var link = item.dataset.link;
            fetch(ctx + '/notifications', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'action=markRead&id=' + encodeURIComponent(id)
            }).finally(function () {
                if (link) {
                    window.location.href = ctx + link;
                } else {
                    item.classList.remove('unread');
                    item.querySelector('.unread-dot') && item.querySelector('.unread-dot').remove();
                }
            });
        });
    });

    /* ── Mark all as read ── */
    var markAllBtn = document.getElementById('markAllBtn');
    if (markAllBtn) {
        markAllBtn.addEventListener('click', function () {
            fetch(ctx + '/notifications', {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: 'action=markAll'
            }).then(function () {
                document.querySelectorAll('.notif-item.unread').forEach(function (el) {
                    el.classList.remove('unread');
                    var dot = el.querySelector('.unread-dot');
                    if (dot) dot.remove();
                });
                /* update header badge */
                var badge = document.getElementById('notifBadge');
                if (badge) badge.classList.add('d-none');
            });
        });
    }
})();
