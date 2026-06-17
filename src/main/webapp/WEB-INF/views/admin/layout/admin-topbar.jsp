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
            <button class="btn-notif" id="adminNotifBtn" title="Thông báo">
                <i class="bi bi-bell-fill" style="font-size:17px;"></i>
                <span class="badge rounded-pill bg-danger d-none" id="adminNotifBadge"
                      style="position:absolute;top:2px;right:2px;font-size:9px;padding:3px 5px;min-width:17px;line-height:1.2;border:2px solid #fff;">0</span>
            </button>

            <!-- Dropdown thông báo -->
            <div id="adminNotifDropdown" style="
                    display:none;position:absolute;right:0;top:calc(100% + 8px);
                    width:360px;max-height:460px;overflow-y:auto;
                    background:#fff;border-radius:16px;
                    box-shadow:0 8px 32px rgba(0,0,0,.15);
                    z-index:1100;border:1px solid #e5e7eb;">
                <div style="padding:14px 18px;border-bottom:1px solid #f3f4f6;display:flex;justify-content:space-between;align-items:center;position:sticky;top:0;background:#fff;z-index:1;border-radius:16px 16px 0 0;">
                    <span style="font-weight:800;font-size:14px;color:#1a1a2e;">
                        <i class="bi bi-bell me-2" style="color:#F37021;"></i>Thông báo
                    </span>
                    <button id="adminMarkAllBtn" style="background:none;border:none;color:#F37021;font-size:12px;cursor:pointer;font-weight:700;padding:4px 8px;border-radius:6px;transition:background .15s;"
                            onmouseover="this.style.background='#fff7f3'" onmouseout="this.style.background='none'">
                        Đọc tất cả
                    </button>
                </div>
                <div id="adminNotifList">
                    <div style="text-align:center;padding:32px;color:#9ca3af;font-size:13px;">
                        <i class="bi bi-hourglass-split" style="font-size:20px;display:block;margin-bottom:8px;"></i>Đang tải...
                    </div>
                </div>
            </div>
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
