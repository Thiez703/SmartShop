<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Admin Sidebar Fragment — include vào mỗi trang admin.
  Yêu cầu biến: ${activePage} — tên trang đang active
  (dashboard, products, categories, orders, users, reports)
--%>
<c:set var="su" value="${sessionScope.sessionUser}"/>
<aside class="admin-sidebar" id="adminSidebar">

    <!-- Logo -->
    <a href="${pageContext.request.contextPath}/admin" class="sidebar-logo" style="text-decoration:none;">
        <i class="bi bi-bag-heart-fill"></i>
        <span>SmartShop</span>
        <small>Admin</small>
    </a>

    <!-- Navigation -->
    <nav class="sidebar-nav">
        <div class="nav-group-label">Tổng quan</div>
        <a href="${pageContext.request.contextPath}/admin"
           class="sidebar-link ${activePage == 'dashboard' ? 'active' : ''}">
            <i class="bi bi-speedometer2"></i><span>Dashboard</span>
        </a>

        <div class="nav-group-label">Quản lý</div>
        <a href="${pageContext.request.contextPath}/admin/products"
           class="sidebar-link ${activePage == 'products' ? 'active' : ''}">
            <i class="bi bi-box-seam"></i><span>Sản phẩm</span>
        </a>
        <a href="${pageContext.request.contextPath}/admin/categories"
           class="sidebar-link ${activePage == 'categories' ? 'active' : ''}">
            <i class="bi bi-grid-3x3-gap"></i><span>Danh mục</span>
        </a>
        <a href="${pageContext.request.contextPath}/admin/orders"
           class="sidebar-link ${activePage == 'orders' ? 'active' : ''}">
            <i class="bi bi-receipt"></i><span>Đơn hàng</span>
        </a>
        <a href="${pageContext.request.contextPath}/admin/users"
           class="sidebar-link ${activePage == 'users' ? 'active' : ''}">
            <i class="bi bi-people"></i><span>Người dùng</span>
        </a>

        <div class="nav-group-label">Phân tích</div>
        <a href="${pageContext.request.contextPath}/admin/reports"
           class="sidebar-link ${activePage == 'reports' ? 'active' : ''}">
            <i class="bi bi-bar-chart-line"></i><span>Báo cáo</span>
        </a>
    </nav>

    <!-- User bottom -->
    <div class="sidebar-bottom">
        <div class="sidebar-user">
            <div class="sidebar-avatar">
                <c:choose>
                    <c:when test="${not empty su and not empty su.fullname}">
                        ${su.fullname.substring(0,1).toUpperCase()}
                    </c:when>
                    <c:otherwise>A</c:otherwise>
                </c:choose>
            </div>
            <div class="sidebar-user-info">
                <div class="sidebar-user-name">
                    <c:choose>
                        <c:when test="${not empty su and not empty su.fullname}">
                            <c:out value="${su.fullname}"/>
                        </c:when>
                        <c:otherwise>Admin</c:otherwise>
                    </c:choose>
                </div>
                <div class="sidebar-user-role">Quản trị viên</div>
            </div>
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="sidebar-logout" title="Đăng xuất">
            <i class="bi bi-box-arrow-right"></i>
        </a>
    </div>
</aside>
