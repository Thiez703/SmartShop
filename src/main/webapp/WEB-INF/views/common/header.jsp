<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="ctx" content="${pageContext.request.contextPath}">
    <title>${not empty pageTitle ? pageTitle : 'SmartShop — Mua sắm thông minh'}</title>
    <meta name="description" content="SmartShop — Thương mại điện tử mini. Hàng ngàn sản phẩm, giao hàng tận nơi.">

    <!-- Google Fonts — Inter (hỗ trợ tiếng Việt) -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&subset=vietnamese&display=swap" rel="stylesheet">

    <!-- Bootstrap 5 CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/bootstrap.min.css">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/bootstrap-icons.min.css">

    <!-- SmartShop Global CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">

    <!-- Page-specific CSS (optional, set by including page) -->
    <c:if test="${not empty extraCss}">
        <link rel="stylesheet" href="${pageContext.request.contextPath}${extraCss}">
    </c:if>
</head>
<body>

<!-- ==================== NAVBAR ==================== -->
<nav class="smartshop-nav navbar navbar-expand-lg navbar-light" id="mainNav">
    <div class="container">

        <!-- Logo -->
        <a class="nav-logo navbar-brand" href="${pageContext.request.contextPath}/">
            <i class="bi bi-bag-heart-fill"></i>
            SmartShop
        </a>

        <!-- Hamburger (mobile) -->
        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse" data-bs-target="#navbarContent"
                aria-controls="navbarContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- Collapse content -->
        <div class="collapse navbar-collapse" id="navbarContent">

            <!-- Search bar (desktop) -->
            <div class="nav-search-wrap d-none d-lg-block">
                <form class="nav-search" action="${pageContext.request.contextPath}/products" method="get">
                    <input type="text" name="keyword" placeholder="Tìm kiếm sản phẩm..."
                           value="${param.keyword}" autocomplete="off">
                    <button type="submit" class="nav-search-btn" aria-label="Tìm kiếm"><i class="bi bi-search"></i></button>
                </form>
            </div>

            <!-- Search bar (mobile only — inside collapse) -->
            <div class="nav-search-mobile d-block d-lg-none">
                <form class="nav-search" action="${pageContext.request.contextPath}/products" method="get">
                    <input type="text" name="keyword" placeholder="Tìm kiếm sản phẩm..."
                           value="${param.keyword}" autocomplete="off">
                    <button type="submit" class="nav-search-btn" aria-label="Tìm kiếm"><i class="bi bi-search"></i></button>
                </form>
            </div>

            <!-- Spacer -->
            <div class="flex-grow-1 d-lg-none"></div>

            <!-- Right actions -->
            <div class="nav-actions ms-auto">

                <!-- Trang chủ -->
                <a href="${pageContext.request.contextPath}/home"
                   class="nav-icon-btn" title="Trang chủ">
                    <i class="bi bi-house-door"></i>
                </a>

                <!-- Danh mục (mobile menu) -->
                <div class="d-none d-lg-block">
                    <div class="dropdown">
                        <button class="nav-categories-btn dropdown-toggle" type="button"
                                data-bs-toggle="dropdown" aria-expanded="false">
                            <i class="bi bi-grid-fill me-1"></i> Danh mục
                        </button>
                        <ul class="dropdown-menu shadow border-0 rounded-3 py-2 mt-2">
                            <c:choose>
                                <c:when test="${not empty categories}">
                                    <c:forEach var="cat" items="${categories}">
                                        <li>
                                            <a class="dropdown-item py-2 px-3"
                                               href="${pageContext.request.contextPath}/category?id=${cat.id}">
                                                <i class="bi ${cat.icon} me-2 text-primary-custom"></i> ${cat.name}
                                            </a>
                                        </li>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <li><a class="dropdown-item py-2 px-3" href="#"><i class="bi bi-phone me-2 text-primary-custom"></i>Điện thoại</a></li>
                                    <li><a class="dropdown-item py-2 px-3" href="#"><i class="bi bi-laptop me-2 text-primary-custom"></i>Laptop</a></li>
                                    <li><a class="dropdown-item py-2 px-3" href="#"><i class="bi bi-handbag me-2 text-primary-custom"></i>Thời trang</a></li>
                                    <li><a class="dropdown-item py-2 px-3" href="#"><i class="bi bi-house me-2 text-primary-custom"></i>Nhà cửa</a></li>
                                    <li><a class="dropdown-item py-2 px-3" href="#"><i class="bi bi-book me-2 text-primary-custom"></i>Sách</a></li>
                                </c:otherwise>
                            </c:choose>
                        </ul>
                    </div>
                </div>

                <!-- Giỏ hàng + mini dropdown -->
                <div class="cart-wrapper">
                    <a href="${pageContext.request.contextPath}/cart"
                       class="nav-icon-btn" title="Giỏ hàng">
                        <i class="bi bi-cart3"></i>
                        <span class="nav-badge ${cartItemCount > 0 ? '' : 'd-none'}"
                              id="cartCount">${not empty cartItemCount ? cartItemCount : 0}</span>
                    </a>


                </div>

                <!-- Chuông thông báo (chỉ khi đã đăng nhập) -->
                <c:if test="${not empty sessionUser}">
                <div class="dropdown">
                    <a href="#" class="nav-icon-btn dropdown-toggle" id="notifBtn" data-bs-toggle="dropdown" aria-expanded="false"
                            style="cursor:pointer;position:relative;text-decoration:none;color:#ffffff;display:inline-flex;align-items:center;justify-content:center;">
                        <i class="bi bi-bell" style="color:#ffffff;"></i>
                        <span class="nav-badge ${unreadNotifCount > 0 ? '' : 'd-none'}"
                              id="notifBadge">${not empty unreadNotifCount ? unreadNotifCount : 0}</span>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end shadow border-0 rounded-3 py-2 mt-2" style="width: 320px; max-height: 400px; overflow-y: auto;">
                        <li><h6 class="dropdown-header fw-bold" style="font-size:14px;">Thông báo mới</h6></li>
                        <c:choose>
                            <c:when test="${not empty topNotifications}">
                                <c:forEach var="n" items="${topNotifications}">
                                    <c:url var="notifUrl" value="/notifications">
                                        <c:param name="markRead" value="${n.id}"/>
                                        <c:if test="${not empty n.link}"><c:param name="to" value="${n.link}"/></c:if>
                                    </c:url>
                                    <li>
                                        <a class="dropdown-item py-2" href="${notifUrl}" style="white-space: normal; line-height: 1.4; border-bottom: 1px solid #f0f0f0; ${not n.read ? 'background-color: #f8f9fa; font-weight: 600;' : ''}">
                                            <div style="font-size:13px; color: #333;">${n.title}</div>
                                            <div style="font-size:12px; color: #666; margin-top: 4px;">${n.message}</div>
                                        </a>
                                    </li>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <li><span class="dropdown-item-text text-muted py-3 text-center d-block" style="font-size:13px;">Chưa có thông báo nào</span></li>
                            </c:otherwise>
                        </c:choose>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item text-center text-primary fw-semibold" href="${pageContext.request.contextPath}/notifications" style="font-size:13px;">Xem tất cả</a></li>
                    </ul>
                </div>
                </c:if>

                <!-- Login / User -->
                <c:choose>
                    <c:when test="${not empty sessionUser}">
                        <div class="dropdown">
                            <button class="nav-icon-btn dropdown-toggle" type="button"
                                    data-bs-toggle="dropdown" aria-expanded="false"
                                    style="font-size:13px;gap:6px;padding:7px 12px;">
                                <i class="bi bi-person-circle me-1"></i> ${sessionUser.fullname}
                            </button>
                            <ul class="dropdown-menu dropdown-menu-end shadow border-0 rounded-3 py-2 mt-2">
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/profile">Tài khoản</a></li>
                                <li><a class="dropdown-item" href="${pageContext.request.contextPath}/orders">Đơn hàng</a></li>
                                <c:if test="${sessionUser.admin}">
                                    <li><hr class="dropdown-divider"></li>
                                    <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/admin">Admin</a></li>
                                </c:if>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logout">Đăng xuất</a></li>
                            </ul>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <a href="${pageContext.request.contextPath}/login">
                            <button class="btn-login">Đăng nhập</button>
                        </a>
                    </c:otherwise>
                </c:choose>

            </div><!-- /nav-actions -->
        </div><!-- /collapse -->
    </div><!-- /container -->
</nav>
<!-- END NAVBAR -->

<%-- Flash error (tồn kho, v.v.) set từ session --%>
<c:if test="${not empty sessionScope.flashError}">
    <div style="position:fixed;top:70px;left:50%;transform:translateX(-50%);z-index:9999;min-width:300px;max-width:480px;width:90%;">
        <div class="alert alert-danger alert-dismissible mb-0 shadow" role="alert" style="border-radius:12px;font-size:14px;">
            <i class="bi bi-exclamation-circle me-1"></i>${sessionScope.flashError}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </div>
    <c:remove var="flashError" scope="session"/>
</c:if>
