<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Đơn hàng của tôi — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/order-list.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="page-wrapper">
<div class="container" style="max-width:800px;">
    <div class="page-heading">
        <i class="bi bi-receipt"></i> Đơn hàng của tôi
    </div>

    <!-- Status tabs -->
    <div class="status-tabs">
        <button class="status-tab active">Tất cả</button>
        <button class="status-tab"><i class="bi bi-clock me-1"></i>Chờ xác nhận</button>
        <button class="status-tab"><i class="bi bi-check-circle me-1"></i>Đã xác nhận</button>
        <button class="status-tab"><i class="bi bi-truck me-1"></i>Đang giao</button>
        <button class="status-tab"><i class="bi bi-bag-check me-1"></i>Đã giao</button>
        <button class="status-tab"><i class="bi bi-x-circle me-1"></i>Đã hủy</button>
    </div>

    <!-- Order 1: PENDING -->
    <div class="order-card">
        <div class="order-card-header">
            <div>
                <span class="order-code"><i class="bi bi-hash"></i>SS-2025052501</span>
                <span class="order-date ms-2">25/05/2025, 10:23</span>
            </div>
            <span class="status-badge badge-pending"><i class="bi bi-clock"></i>Chờ xác nhận</span>
        </div>
        <div class="order-card-body">
            <div class="order-product-imgs">
                <div class="order-product-img"><img src="https://placehold.co/56x56/F5F7FA/F37021?text=1" alt="SP1"></div>
                <div class="order-product-img"><img src="https://placehold.co/56x56/E3F2FD/0066B3?text=2" alt="SP2"></div>
            </div>
            <div class="order-product-info">
                <div class="order-product-name">Điện thoại XYZ Pro Max + 1 sản phẩm khác</div>
                <div class="order-product-qty">Tổng 2 sản phẩm</div>
            </div>
            <div class="order-total">26.490.000₫</div>
        </div>
        <div class="order-card-footer">
            <button class="btn-cancel"><i class="bi bi-x-circle me-1"></i>Hủy đơn</button>
            <a href="${pageContext.request.contextPath}/orders/detail?id=1" class="btn-detail"><i class="bi bi-eye me-1"></i>Xem chi tiết</a>
        </div>
    </div>

    <!-- Order 2: CONFIRMED -->
    <div class="order-card">
        <div class="order-card-header">
            <div>
                <span class="order-code"><i class="bi bi-hash"></i>SS-2025051802</span>
                <span class="order-date ms-2">18/05/2025, 14:05</span>
            </div>
            <span class="status-badge badge-confirmed"><i class="bi bi-check-circle"></i>Đã xác nhận</span>
        </div>
        <div class="order-card-body">
            <div class="order-product-imgs">
                <div class="order-product-img"><img src="https://placehold.co/56x56/E8F5E9/2E7D32?text=3" alt="SP3"></div>
            </div>
            <div class="order-product-info">
                <div class="order-product-name">Tai nghe True Wireless DEF Pro ANC</div>
                <div class="order-product-qty">x2 sản phẩm</div>
            </div>
            <div class="order-total">2.580.000₫</div>
        </div>
        <div class="order-card-footer">
            <button class="btn-cancel"><i class="bi bi-x-circle me-1"></i>Hủy đơn</button>
            <a href="${pageContext.request.contextPath}/orders/detail?id=2" class="btn-detail"><i class="bi bi-eye me-1"></i>Xem chi tiết</a>
        </div>
    </div>

    <!-- Order 3: SHIPPING -->
    <div class="order-card">
        <div class="order-card-header">
            <div>
                <span class="order-code"><i class="bi bi-hash"></i>SS-2025051003</span>
                <span class="order-date ms-2">10/05/2025, 09:30</span>
            </div>
            <span class="status-badge badge-shipping"><i class="bi bi-truck"></i>Đang giao hàng</span>
        </div>
        <div class="order-card-body">
            <div class="order-product-imgs">
                <div class="order-product-img"><img src="https://placehold.co/56x56/FFF3E0/F37021?text=4" alt="SP4"></div>
            </div>
            <div class="order-product-info">
                <div class="order-product-name">Laptop ABC UltraBook i7 16GB 512GB SSD</div>
                <div class="order-product-qty">x1 sản phẩm</div>
            </div>
            <div class="order-total">18.500.000₫</div>
        </div>
        <div class="order-card-footer">
            <button class="btn-received"><i class="bi bi-bag-check me-1"></i>Đã nhận hàng</button>
            <a href="${pageContext.request.contextPath}/orders/detail?id=3" class="btn-detail"><i class="bi bi-eye me-1"></i>Xem chi tiết</a>
        </div>
    </div>

    <!-- Order 4: DELIVERED -->
    <div class="order-card">
        <div class="order-card-header">
            <div>
                <span class="order-code"><i class="bi bi-hash"></i>SS-2025042804</span>
                <span class="order-date ms-2">28/04/2025, 16:45</span>
            </div>
            <span class="status-badge badge-delivered"><i class="bi bi-bag-check"></i>Đã giao hàng</span>
        </div>
        <div class="order-card-body">
            <div class="order-product-imgs">
                <div class="order-product-img"><img src="https://placehold.co/56x56/E8F5E9/2E7D32?text=5" alt="SP5"></div>
                <div class="order-product-img"><img src="https://placehold.co/56x56/E3F2FD/0066B3?text=6" alt="SP6"></div>
                <div class="order-product-img"><img src="https://placehold.co/56x56/F5F7FA/F37021?text=7" alt="SP7"></div>
            </div>
            <div class="order-product-info">
                <div class="order-product-name">Bàn phím cơ GHI Pro + 2 sản phẩm khác</div>
                <div class="order-product-qty">Tổng 3 sản phẩm</div>
            </div>
            <div class="order-total">3.750.000₫</div>
        </div>
        <div class="order-card-footer">
            <a href="${pageContext.request.contextPath}/orders/detail?id=4" class="btn-detail"><i class="bi bi-eye me-1"></i>Xem chi tiết</a>
        </div>
    </div>

    <!-- Order 5: CANCELLED -->
    <div class="order-card">
        <div class="order-card-header">
            <div>
                <span class="order-code"><i class="bi bi-hash"></i>SS-2025041505</span>
                <span class="order-date ms-2">15/04/2025, 11:00</span>
            </div>
            <span class="status-badge badge-cancelled"><i class="bi bi-x-circle"></i>Đã hủy</span>
        </div>
        <div class="order-card-body">
            <div class="order-product-imgs">
                <div class="order-product-img"><img src="https://placehold.co/56x56/F5F7FA/BDBDBD?text=8" alt="SP8"></div>
            </div>
            <div class="order-product-info">
                <div class="order-product-name">Chuột không dây JKL Ergonomic Pro</div>
                <div class="order-product-qty">x1 sản phẩm</div>
            </div>
            <div class="order-total" style="color:var(--text-muted);">690.000₫</div>
        </div>
        <div class="order-card-footer">
            <a href="${pageContext.request.contextPath}/orders/detail?id=5" class="btn-detail"><i class="bi bi-eye me-1"></i>Xem chi tiết</a>
        </div>
    </div>

</div>
</main>

<c:set var="extraJs" value="/assets/js/pages/order-list.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
