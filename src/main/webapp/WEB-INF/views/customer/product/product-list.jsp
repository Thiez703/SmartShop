<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Sản phẩm — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/product-list.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<%-- Biến tiện ích --%>
<c:set var="ctx" value="${pageContext.request.contextPath}" scope="request"/>
<c:set var="noImg" value="${ctx}/assets/images/no-image.svg" scope="request"/>

<main class="page-wrapper">
<div class="container">

    <!-- Gọi file hiển thị thanh điều hướng (Breadcrumb) cho danh sách sản phẩm -->
    <jsp:include page="_product_list_breadcrumb.jsp"/>

    <div class="row g-4">

        <!-- ====== SIDEBAR (Desktop) ====== -->
        <div class="col-lg-3 d-none d-lg-block">
            <!-- Gọi file hiển thị bộ lọc bên trái (Danh mục, Giá, Sao) dành cho Desktop -->
            <jsp:include page="_product_list_sidebar.jsp"/>
        </div>

        <!-- ====== CONTENT ====== -->
        <div class="col-lg-9">

            <!-- Mobile filter button -->
            <div class="d-lg-none mb-3">
                <button class="btn-filter-mobile" data-bs-toggle="offcanvas" data-bs-target="#filterOffcanvas">
                    <i class="bi bi-funnel-fill me-1"></i> Bộ lọc
                </button>
            </div>

            <!-- Gọi file hiển thị thanh đếm số lượng và bộ chọn sắp xếp sản phẩm -->
            <jsp:include page="_product_list_sort_bar.jsp"/>

            <!-- Gọi file hiển thị lưới danh sách các thẻ sản phẩm -->
            <jsp:include page="_product_list_grid.jsp"/>

            <!-- Gọi file hiển thị bộ nút chuyển trang (Phân trang) -->
            <jsp:include page="_product_list_paging.jsp"/>

        </div><!-- /col-lg-9 -->
    </div><!-- /row -->
</div><!-- /container -->
</main>

<!-- Gọi file chứa giao diện bộ lọc dành riêng cho thiết bị di động (Offcanvas) -->
<jsp:include page="_product_list_mobile_filter.jsp"/>

<c:set var="extraJs" value="/assets/js/pages/product-list.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
