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

            <!-- Search bar (hidden on mobile, shown on tablet+) -->
            <div class="nav-search-wrap d-none d-lg-block">
                <form class="nav-search" action="${pageContext.request.contextPath}/search" method="get">
                    <input type="text" name="q" placeholder="Tìm kiếm sản phẩm..."
                           value="${param.q}" autocomplete="off">
                    <button type="submit" class="nav-search-btn" aria-label="Tìm kiếm"><i class="bi bi-search"></i></button>
                </form>
            </div>

            <!-- Spacer -->
            <div class="flex-grow-1 d-lg-none"></div>

            <!-- Right actions -->
            <div class="nav-actions ms-auto">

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
                    <a href="${pageContext.request.contextPath}/cart" class="nav-icon-btn" title="Giỏ hàng">
                        <i class="bi bi-cart3"></i>
                        <span class="nav-badge" id="cartCount">
                            ${not empty cartItemCount ? cartItemCount : 0}
                        </span>
                    </a>

                    <!-- Mini Cart Dropdown -->
                    <div class="mini-cart-dropdown">
                        <div class="mini-cart-title"><i class="bi bi-cart3 me-1"></i> Giỏ hàng</div>
                        <c:choose>
                            <c:when test="${not empty cartItems}">
                                <c:forEach var="item" items="${cartItems}" varStatus="s">
                                    <c:if test="${s.index < 3}">
                                        <div class="d-flex gap-2 mb-2 align-items-center">
                                            <div style="width:44px;height:44px;border-radius:6px;overflow:hidden;background:#f0f0f0;flex-shrink:0;">
                                                <img src="${not empty item.product.images ? pageContext.request.contextPath.concat(item.product.images[0].imageUrl) : pageContext.request.contextPath.concat('/assets/images/no-image.png')}"
                                                     alt="${item.product.name}" style="width:100%;height:100%;object-fit:cover;">
                                            </div>
                                            <div class="flex-grow-1 overflow-hidden">
                                                <div style="font-size:12px;font-weight:500;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;">${item.product.name}</div>
                                                <div style="font-size:11px;color:#F37021;font-weight:700;">x${item.quantity}</div>
                                            </div>
                                        </div>
                                    </c:if>
                                </c:forEach>
                                <c:if test="${cartItems.size() > 3}">
                                    <p style="font-size:12px;color:#757575;text-align:center;">+${cartItems.size() - 3} sản phẩm khác</p>
                                </c:if>
                            </c:when>
                            <c:otherwise>
                                <div class="mini-cart-empty">
                                    <i class="bi bi-cart-x empty-icon"></i>
                                    Giỏ hàng đang trống
                                </div>
                            </c:otherwise>
                        </c:choose>
                        <a href="${pageContext.request.contextPath}/cart" class="btn-view-cart">
                            Xem giỏ hàng
                        </a>
                    </div>
                </div>

                <!-- Thông báo (chỉ khi đã đăng nhập) -->
                <c:if test="${not empty sessionUser}">
                <a href="${pageContext.request.contextPath}/orders" class="nav-icon-btn" title="Thông báo"
                   style="position:relative;">
                    <i class="bi bi-bell"></i>
                    <c:if test="${unreadNotifCount > 0}">
                        <span class="nav-badge">${unreadNotifCount}</span>
                    </c:if>
                </a>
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
