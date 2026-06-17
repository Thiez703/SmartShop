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

<script>var __adminCtx = '${pageContext.request.contextPath}';</script>
<script src="${pageContext.request.contextPath}/assets/js/admin/admin-topbar.js"></script>
