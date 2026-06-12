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
                <form class="nav-search" action="${pageContext.request.contextPath}/search" method="get">
                    <input type="text" name="q" placeholder="Tìm kiếm sản phẩm..."
                           value="${param.q}" autocomplete="off">
                    <button type="submit" class="nav-search-btn" aria-label="Tìm kiếm"><i class="bi bi-search"></i></button>
                </form>
            </div>

            <!-- Search bar (mobile only — inside collapse) -->
            <div class="nav-search-mobile d-block d-lg-none">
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
                        <span class="nav-badge" id="cartCount"
                              style="${cartItemCount > 0 ? '' : 'display:none'}">
                            ${not empty cartItemCount ? cartItemCount : 0}
                        </span>
                    </a>

                    <div class="mini-cart-dropdown" id="miniCartDropdown">
                        <div class="mini-cart-title">
                            <i class="bi bi-cart3 me-1"></i> Giỏ hàng
                        </div>
                        <div id="miniCartContent">
                            <div class="text-center py-2 text-muted" style="font-size:12px">Đang tải...</div>
                        </div>
                        <a href="${pageContext.request.contextPath}/cart" class="btn-view-cart">
                            Xem giỏ hàng
                        </a>
                    </div>
                </div>

                <script>
                (function() {
                    var ctx = '${pageContext.request.contextPath}';
                    var wrapper = document.querySelector('.cart-wrapper');
                    if (!wrapper) return;

                    wrapper.addEventListener('mouseenter', function() {
                        loadMiniCart();
                    });

                    function loadMiniCart() {
                        fetch(ctx + '/cart?action=preview')
                        .then(function(r) { return r.json(); })
                        .then(function(data) {
                            var c = document.getElementById('miniCartContent');
                            if (!c) return;
                            if (!data.items || data.items.length === 0) {
                                c.innerHTML = '<div class="mini-cart-empty">' +
                                    '<i class="bi bi-cart-x empty-icon"></i>Giỏ hàng đang trống</div>';
                                return;
                            }
                            var html = '';
                            data.items.slice(0, 3).forEach(function(item) {
                                html += '<div class="d-flex gap-2 mb-2 align-items-center">' +
                                    '<div style="width:44px;height:44px;border-radius:6px;overflow:hidden;background:#f0f0f0;flex-shrink:0">' +
                                    '<img src="' + ctx + item.imageUrl + '" ' +
                                    'onerror="this.src=\'' + ctx + '/assets/images/no-image.png\'" ' +
                                    'alt="" style="width:100%;height:100%;object-fit:cover"></div>' +
                                    '<div class="flex-grow-1 overflow-hidden">' +
                                    '<div style="font-size:12px;font-weight:500;white-space:nowrap;overflow:hidden;text-overflow:ellipsis">' + item.productName + '</div>' +
                                    '<div style="font-size:11px;color:#F37021;font-weight:700">x' + item.quantity +
                                    ' · ' + item.price.toLocaleString('vi-VN') + ' ₫</div>' +
                                    '</div></div>';
                            });
                            if (data.items.length > 3) {
                                html += '<p style="font-size:12px;color:#757575;text-align:center;margin:4px 0">+' +
                                    (data.items.length - 3) + ' sản phẩm khác</p>';
                            }
                            html += '<div style="border-top:1px solid #eee;margin-top:6px;padding-top:6px;' +
                                'display:flex;justify-content:space-between;font-size:12px">' +
                                '<span style="color:#757575">Tổng cộng</span>' +
                                '<span style="font-weight:700;color:#F37021">' +
                                data.total.toLocaleString('vi-VN') + ' ₫</span></div>';
                            c.innerHTML = html;
                        })
                        .catch(function() {
                            var c = document.getElementById('miniCartContent');
                            if (c) c.innerHTML = '<div class="mini-cart-empty">' +
                                '<i class="bi bi-cart-x empty-icon"></i>Không thể tải</div>';
                        });
                    }
                })();
                </script>

                <!-- Chuông thông báo + dropdown (chỉ khi đã đăng nhập) -->
                <c:if test="${not empty sessionUser}">
                <div style="position:relative;">
                    <button class="nav-icon-btn" id="notifBtn"
                            style="cursor:pointer;position:relative;">
                        <i class="bi bi-bell"></i>
                        <span class="nav-badge ${unreadNotifCount > 0 ? '' : 'd-none'}"
                              id="notifBadge">${not empty unreadNotifCount ? unreadNotifCount : 0}</span>
                    </button>

                    <!-- Notification Dropdown -->
                    <div id="notifDropdown" style="
                            display:none;position:absolute;right:0;top:calc(100% + 8px);
                            width:360px;max-height:480px;overflow-y:auto;
                            background:#fff;border-radius:12px;
                            box-shadow:0 4px 24px rgba(0,0,0,.15);
                            z-index:1060;border:1px solid #eee;">
                        <!-- Header -->
                        <div style="display:flex;justify-content:space-between;align-items:center;
                                    padding:12px 16px;border-bottom:1px solid #f0f0f0;position:sticky;top:0;background:#fff;">
                            <span style="font-weight:700;font-size:14px;">Thông báo</span>
                            <button id="markAllBtn"
                                    style="background:none;border:none;color:#F37021;
                                           font-size:12px;cursor:pointer;padding:0;font-weight:500;">
                                Đánh dấu tất cả đã đọc
                            </button>
                        </div>
                        <!-- Danh sách -->
                        <div id="notifList">
                            <div style="text-align:center;padding:24px;color:#999;font-size:13px;">
                                Đang tải...
                            </div>
                        </div>
                    </div>
                </div>

                <script>
                (function() {
                    var ctx      = '${pageContext.request.contextPath}';
                    var btn      = document.getElementById('notifBtn');
                    var dropdown = document.getElementById('notifDropdown');
                    var markAllBtn = document.getElementById('markAllBtn');
                    if (!btn || !dropdown) return;

                    // Mở / đóng dropdown
                    btn.addEventListener('click', function(e) {
                        e.stopPropagation();
                        var isOpen = dropdown.style.display === 'block';
                        dropdown.style.display = isOpen ? 'none' : 'block';
                        if (!isOpen) loadNotifications();
                    });

                    // Đóng khi click ngoài
                    document.addEventListener('click', function(e) {
                        if (!dropdown.contains(e.target) && e.target !== btn) {
                            dropdown.style.display = 'none';
                        }
                    });

                    // Đánh dấu tất cả đã đọc
                    if (markAllBtn) {
                        markAllBtn.addEventListener('click', function() {
                            fetch(ctx + '/notifications', {
                                method: 'POST',
                                headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                                body: 'action=markAll'
                            }).then(function() {
                                loadNotifications();
                                updateBadge(0);
                            });
                        });
                    }

                    function loadNotifications() {
                        document.getElementById('notifList').innerHTML =
                            '<div style="text-align:center;padding:24px;color:#999;font-size:13px;">Đang tải...</div>';
                        fetch(ctx + '/notifications?action=list')
                            .then(function(r) { return r.json(); })
                            .then(function(data) {
                                updateBadge(data.unread);
                                renderList(data.notifications);
                            })
                            .catch(function() {
                                document.getElementById('notifList').innerHTML =
                                    '<div style="text-align:center;padding:24px;color:#999;font-size:13px;">Không thể tải thông báo.</div>';
                            });
                    }

                    function renderList(items) {
                        var container = document.getElementById('notifList');
                        if (!items || items.length === 0) {
                            container.innerHTML =
                                '<div style="text-align:center;padding:32px 16px;color:#999;">' +
                                '<i class="bi bi-bell-slash" style="font-size:2rem;display:block;margin-bottom:8px;"></i>' +
                                '<span style="font-size:13px;">Chưa có thông báo nào</span></div>';
                            return;
                        }
                        var html = '';
                        items.forEach(function(n) {
                            var icon = getIcon(n.type);
                            var bg   = n.isRead ? '#fff' : '#FFF8F5';
                            var dot  = n.isRead ? '' :
                                '<span style="width:8px;height:8px;border-radius:50%;background:#F37021;flex-shrink:0;margin-top:6px;"></span>';
                            html +=
                                '<div class="notif-item-row" data-id="' + n.id + '" data-link="' + n.link + '" ' +
                                'style="display:flex;gap:10px;padding:12px 16px;cursor:pointer;' +
                                'border-bottom:1px solid #f5f5f5;background:' + bg + ';transition:background .15s;">' +
                                '<div style="width:36px;height:36px;border-radius:50%;background:#FFF0E6;' +
                                'display:flex;align-items:center;justify-content:center;flex-shrink:0;font-size:16px;">' + icon + '</div>' +
                                '<div style="flex:1;min-width:0;">' +
                                '<div style="font-size:13px;font-weight:' + (n.isRead ? '400' : '600') + ';color:#222;margin-bottom:2px;">' + escHtml(n.title) + '</div>' +
                                '<div style="font-size:12px;color:#666;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;">' + escHtml(n.message) + '</div>' +
                                '<div style="font-size:11px;color:#999;margin-top:3px;">' + formatTime(n.createdAt) + '</div>' +
                                '</div>' + dot + '</div>';
                        });
                        container.innerHTML = html;

                        container.querySelectorAll('.notif-item-row').forEach(function(el) {
                            el.addEventListener('mouseover', function() { this.style.background = '#FFF3EC'; });
                            el.addEventListener('mouseout',  function() { this.style.background = this.dataset.id && !this.classList.contains('read') ? '#FFF8F5' : '#fff'; });
                            el.addEventListener('click', function() {
                                var id   = this.dataset.id;
                                var link = this.dataset.link;
                                fetch(ctx + '/notifications', {
                                    method: 'POST',
                                    headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                                    body: 'action=markRead&id=' + id
                                });
                                dropdown.style.display = 'none';
                                if (link) window.location.href = ctx + link;
                            });
                        });
                    }

                    function getIcon(type) {
                        var map = {
                            'ORDER_PLACED':    '🛒',
                            'ORDER_CONFIRMED': '✅',
                            'ORDER_SHIPPING':  '🚚',
                            'ORDER_DELIVERED': '📦',
                            'ORDER_CANCELLED': '❌',
                            'NEW_ORDER_ADMIN': '🔔'
                        };
                        return map[type] || '🔔';
                    }

                    function updateBadge(count) {
                        var badge = document.getElementById('notifBadge');
                        if (!badge) return;
                        if (count > 0) {
                            badge.textContent = count > 99 ? '99+' : count;
                            badge.classList.remove('d-none');
                        } else {
                            badge.classList.add('d-none');
                        }
                    }

                    function formatTime(dateStr) {
                        try {
                            var d    = new Date(dateStr.replace('T', ' '));
                            var diff = Math.floor((Date.now() - d) / 1000);
                            if (diff < 60)    return 'Vừa xong';
                            if (diff < 3600)  return Math.floor(diff / 60) + ' phút trước';
                            if (diff < 86400) return Math.floor(diff / 3600) + ' giờ trước';
                            return Math.floor(diff / 86400) + ' ngày trước';
                        } catch(e) { return ''; }
                    }

                    function escHtml(s) {
                        if (!s) return '';
                        return s.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
                    }
                })();
                </script>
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
