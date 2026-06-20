<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="admin-topbar">
    <div class="topbar-title">
        <i class="${topbarIcon}"></i>${topbarTitle}
    </div>
    <div class="topbar-actions">

        <!-- Ngày tháng -->
        <span class="topbar-date d-none d-lg-inline-flex" style="align-items:center;gap:5px;">
            <i class="bi bi-calendar3"></i>
            <jsp:useBean id="now" class="java.util.Date" />
            <fmt:formatDate value="${now}" pattern="dd/MM/yyyy" />
        </span>

        <!-- Chuông thông báo -->
        <div style="position:relative;display:inline-block;">
            <a href="${pageContext.request.contextPath}/notifications" class="btn-notif" id="adminNotifBtn" title="Thông báo" style="display:inline-flex; align-items:center; justify-content:center; text-decoration:none; color:inherit;">
                <i class="bi bi-bell-fill" style="font-size:17px;"></i>
                <span class="badge rounded-pill bg-danger d-none" id="adminNotifBadge"
                      style="position:absolute;top:2px;right:2px;font-size:9px;padding:3px 5px;min-width:17px;line-height:1.2;border:2px solid #fff;">0</span>
            </a>
        </div>

        <!-- Separator -->
        <div style="width:1px;height:24px;background:#e5e7eb;margin:0 4px;"></div>

        <!-- User info chip -->
        <c:set var="su" value="${sessionScope.sessionUser}"/>
        <div class="topbar-user-box">
            <div class="avatar">
                <c:choose>
                    <c:when test="${not empty su and not empty su.fullname}">
                        ${su.fullname.substring(0,1).toUpperCase()}
                    </c:when>
                    <c:otherwise>A</c:otherwise>
                </c:choose>
            </div>
            <span style="font-size:14px;font-weight:600;color:var(--text-main);max-width:120px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;">
                <c:choose>
                    <c:when test="${not empty su and not empty su.fullname}">
                        <c:out value="${su.fullname}"/>
                    </c:when>
                    <c:otherwise>Admin</c:otherwise>
                </c:choose>
            </span>
            <i class="bi bi-chevron-down" style="font-size:12px;color:var(--text-muted);margin-right:4px;"></i>
        </div>

        <c:if test="${not empty topbarExtra}">
            <div>${topbarExtra}</div>
        </c:if>
    </div>
</div>

<script>var __adminCtx = '${pageContext.request.contextPath}';</script>
<script src="${pageContext.request.contextPath}/assets/js/admin/admin-topbar.js"></script>
