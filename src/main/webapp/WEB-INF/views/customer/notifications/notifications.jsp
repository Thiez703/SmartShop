<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Thông báo — SmartShop" scope="request"/>
<c:set var="extraCss"  value="/assets/css/pages/notifications.css?v=2.0" scope="request"/>
<c:set var="extraJs"   value="/assets/js/pages/notifications.js?v=2.0"  scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<main class="page-wrapper" style="background: radial-gradient(circle at top, #ffffff, #f8f9fc); padding-top: 30px; padding-bottom: 50px; min-height: 80vh;">
<div class="container" style="max-width:760px;">

    <div class="d-flex align-items-center justify-content-between mb-4">
        <h3 class="mb-0 fw-bold d-flex align-items-center" style="font-size: 24px; color:#1a1a2e;">
            <i class="bi bi-bell-fill me-2" style="color:var(--primary);"></i> Thông báo
            <c:if test="${not empty notifications}">
                <span class="badge ms-2" style="font-size:13px; font-weight:600; border-radius:8px; background:rgba(243,112,33,0.1); color:var(--primary);">
                    ${fn:length(notifications)}
                </span>
            </c:if>
        </h3>
        <c:if test="${not empty notifications}">
        <form method="post" action="${ctx}/notifications" class="m-0">
            <input type="hidden" name="action" value="markAll">
            <button type="submit" class="btn btn-sm fw-semibold" style="border-radius:20px; padding:8px 16px; background:#fff; color:var(--primary); border:1px solid rgba(243,112,33,0.2); transition:all .2s;" onmouseover="this.style.background='rgba(243,112,33,0.05)'" onmouseout="this.style.background='#fff'">
                <i class="bi bi-check2-all me-1"></i>Đánh dấu đã đọc
            </button>
        </form>
        </c:if>
    </div>

    <div class="notif-list">
        <c:choose>
            <c:when test="${not empty notifications}">
                <c:forEach var="n" items="${notifications}">
                <c:url var="notifUrl" value="/notifications">
                    <c:param name="markRead" value="${n.id}"/>
                    <c:if test="${not empty n.link}"><c:param name="to" value="${n.link}"/></c:if>
                </c:url>
                <a href="${notifUrl}" class="notif-item ${n.read ? '' : 'unread'}">
                    <c:choose>
                        <c:when test="${fn:containsIgnoreCase(n.type, 'DELIVERED')}">
                            <div class="notif-icon-box icon-success"><i class="bi bi-bag-check-fill"></i></div>
                        </c:when>
                        <c:when test="${fn:containsIgnoreCase(n.type, 'SHIPPING')}">
                            <div class="notif-icon-box icon-primary"><i class="bi bi-truck"></i></div>
                        </c:when>
                        <c:when test="${fn:containsIgnoreCase(n.type, 'CONFIRMED')}">
                            <div class="notif-icon-box icon-success"><i class="bi bi-check-circle-fill"></i></div>
                        </c:when>
                        <c:when test="${fn:containsIgnoreCase(n.type, 'CANCELLED')}">
                            <div class="notif-icon-box icon-danger"><i class="bi bi-x-circle-fill"></i></div>
                        </c:when>
                        <c:when test="${fn:containsIgnoreCase(n.type, 'ORDER')}">
                            <div class="notif-icon-box icon-warning"><i class="bi bi-receipt"></i></div>
                        </c:when>
                        <c:otherwise>
                            <div class="notif-icon-box icon-secondary"><i class="bi bi-bell-fill"></i></div>
                        </c:otherwise>
                    </c:choose>

                    <div class="notif-body">
                        <div class="notif-title">${n.title}</div>
                        <div class="notif-message">${n.message}</div>
                        <div class="notif-time">
                            <i class="bi bi-clock me-1" style="font-size:11px;"></i>
                            ${fn:substring(n.createdAt, 11, 16)} • ${fn:substring(n.createdAt, 8, 10)}/${fn:substring(n.createdAt, 5, 7)}/${fn:substring(n.createdAt, 0, 4)}
                        </div>
                    </div>
                    
                    <c:if test="${not n.read}">
                        <div class="notif-unread-indicator"></div>
                    </c:if>
                </a>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="text-center py-5" style="background:#fff; border-radius:16px; box-shadow:0 4px 15px rgba(0,0,0,0.02); padding: 60px 20px;">
                    <i class="bi bi-bell-slash empty-bell-icon" style="font-size:64px;color:#cbd5e1;display:block;margin-bottom:16px;"></i>
                    <h4 style="font-weight:700;color:#1e293b;margin-bottom:8px;">Chưa có thông báo nào</h4>
                    <p style="color:#64748b;margin-bottom:24px;font-size:15px;">Các cập nhật về đơn hàng và ưu đãi sẽ xuất hiện tại đây.</p>
                    <a href="${ctx}/products" class="btn btn-primary"
                       style="border-radius:24px;padding:12px 32px;font-size:15px;font-weight:600;box-shadow:0 8px 20px rgba(243,112,33,0.25);">
                        <i class="bi bi-cart2 me-2"></i>Tiếp tục mua sắm
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

</div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
