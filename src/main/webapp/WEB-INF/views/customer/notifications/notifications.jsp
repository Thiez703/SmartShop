<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Thông báo — SmartShop" scope="request"/>
<c:set var="extraCss"  value="/assets/css/pages/notifications.css" scope="request"/>
<c:set var="extraJs"   value="/assets/js/pages/notifications.js"  scope="request"/>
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
        <form method="post" action="${ctx}/notifications">
            <input type="hidden" name="action" value="markAll">
            <button type="submit" class="btn btn-sm btn-outline-secondary">
                <i class="bi bi-check2-all me-1"></i>Đánh dấu tất cả đã đọc
            </button>
        </form>
    </div>
    </c:if>

    <div class="notif-list">
        <c:choose>
            <c:when test="${not empty notifications}">
                <c:forEach var="n" items="${notifications}">
                <c:url var="notifUrl" value="/notifications">
                    <c:param name="markRead" value="${n.id}"/>
                    <c:if test="${not empty n.link}"><c:param name="to" value="${n.link}"/></c:if>
                </c:url>
                <a href="${notifUrl}" class="notif-item ${n.read ? '' : 'unread'}" style="display:flex;text-decoration:none;color:inherit;">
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
                </a>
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

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
