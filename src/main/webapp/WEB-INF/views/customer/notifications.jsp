<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Thông báo — SmartShop" scope="request"/>
<c:set var="extraCss"  value="/assets/css/pages/notifications.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<main class="page-wrapper">
<div class="container" style="max-width:760px;">

    <div class="page-heading">
        <i class="bi bi-bell"></i> Thông báo
        <c:if test="${not empty notifications}">
            <span style="font-size:14px;font-weight:400;color:var(--text-muted);margin-left:8px;">
                (${fn:length(notifications)} thông báo)
            </span>
        </c:if>
    </div>

    <!-- Mark-all button -->
    <c:if test="${not empty notifications}">
    <div style="display:flex;justify-content:flex-end;margin-bottom:12px;">
        <button id="markAllBtn" class="btn btn-sm btn-outline-secondary">
            <i class="bi bi-check2-all me-1"></i>Đánh dấu tất cả đã đọc
        </button>
    </div>
    </c:if>

    <div class="notif-list">
        <c:choose>
            <c:when test="${not empty notifications}">
                <c:forEach var="n" items="${notifications}">
                <div class="notif-item ${n.read ? '' : 'unread'}" data-id="${n.id}" data-link="${n.link}">
                    <div class="notif-icon">
                        <c:choose>
                            <c:when test="${fn:containsIgnoreCase(n.type, 'DELIVERED')}">
                                <i class="bi bi-bag-check-fill text-success"></i>
                            </c:when>
                            <c:when test="${fn:containsIgnoreCase(n.type, 'SHIPPING')}">
                                <i class="bi bi-truck text-primary"></i>
                            </c:when>
                            <c:when test="${fn:containsIgnoreCase(n.type, 'CONFIRMED')}">
                                <i class="bi bi-check-circle-fill text-success"></i>
                            </c:when>
                            <c:when test="${fn:containsIgnoreCase(n.type, 'CANCELLED')}">
                                <i class="bi bi-x-circle-fill text-danger"></i>
                            </c:when>
                            <c:when test="${fn:containsIgnoreCase(n.type, 'ORDER')}">
                                <i class="bi bi-receipt text-warning"></i>
                            </c:when>
                            <c:otherwise>
                                <i class="bi bi-bell-fill text-secondary"></i>
                            </c:otherwise>
                        </c:choose>
                    </div>
                    <div class="notif-body">
                        <div class="notif-title">${n.title}</div>
                        <div class="notif-message">${n.message}</div>
                        <div class="notif-time" data-created="${n.createdAt}">
                            ${fn:substring(n.createdAt, 11, 16)}
                            ${fn:substring(n.createdAt, 8, 10)}/${fn:substring(n.createdAt, 5, 7)}/${fn:substring(n.createdAt, 0, 4)}
                            <c:if test="${not n.read}">
                                <span class="unread-dot"></span>
                            </c:if>
                        </div>
                    </div>
                </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="text-center py-5">
                    <i class="bi bi-bell-slash" style="font-size:52px;color:var(--text-muted);"></i>
                    <p class="mt-3 mb-1" style="font-size:16px;font-weight:600;">Chưa có thông báo nào</p>
                    <p style="font-size:13px;color:var(--text-muted);">Các thông báo về đơn hàng sẽ xuất hiện tại đây.</p>
                    <a href="${ctx}/products" class="btn btn-primary mt-2"
                       style="border-radius:20px;padding:8px 24px;font-size:14px;font-weight:600;">
                        <i class="bi bi-bag me-1"></i> Mua sắm ngay
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

</div>
</main>

<style>
.notif-list {
    display: flex;
    flex-direction: column;
    gap: 8px;
}
.notif-item {
    display: flex;
    align-items: flex-start;
    gap: 14px;
    background: #fff;
    border: 1px solid #e9ecef;
    border-radius: 10px;
    padding: 14px 16px;
    cursor: pointer;
    transition: background .15s, box-shadow .15s;
}
.notif-item:hover {
    background: #f8f9fa;
    box-shadow: 0 2px 8px rgba(0,0,0,.07);
}
.notif-item.unread {
    background: #fff8f0;
    border-left: 3px solid var(--primary, #ff6b35);
}
.notif-icon {
    font-size: 22px;
    flex-shrink: 0;
    margin-top: 2px;
    width: 30px;
    text-align: center;
}
.notif-body { flex: 1; min-width: 0; }
.notif-title {
    font-weight: 600;
    font-size: 14px;
    color: #212529;
    margin-bottom: 3px;
}
.notif-message {
    font-size: 13px;
    color: #555;
    margin-bottom: 5px;
    white-space: pre-wrap;
}
.notif-time {
    font-size: 12px;
    color: var(--text-muted, #999);
    display: flex;
    align-items: center;
    gap: 8px;
}
.unread-dot {
    display: inline-block;
    width: 8px; height: 8px;
    border-radius: 50%;
    background: var(--primary, #ff6b35);
}
</style>

<script>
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
</script>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
