<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="${not empty product ? product.name : 'Chi tiết sản phẩm'} — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/product-detail.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<c:set var="ctx"   value="${pageContext.request.contextPath}" scope="request"/>
<c:set var="noImg" value="${ctx}/assets/images/no-image.svg" scope="request"/>

<main class="page-wrapper">
<div class="container">

    <!-- Gọi file hiển thị thanh điều hướng (Trang chủ > Sản phẩm > Tên SP) -->
    <jsp:include page="_product_breadcrumb.jsp"/>

    <!-- Main product section -->
    <div class="row g-4 mb-4">
        <!-- Gọi file hiển thị bộ sưu tập hình ảnh sản phẩm (Gallery) -->
        <jsp:include page="_product_gallery.jsp"/>

        <!-- Product info (col 7) -->
        <div class="col-lg-7">
            <!-- Gọi file hiển thị thông tin cơ bản: Tên, Giá, Đánh giá, Kho hàng -->
            <jsp:include page="_product_info_basic.jsp"/>

            <!-- Gọi file chứa logic chọn số lượng và các nút Thêm vào giỏ / Mua ngay -->
            <jsp:include page="_product_actions.jsp"/>
        </div>
    </div>

    <!-- Gọi file hiển thị khu vực các Tab: Mô tả chi tiết và Danh sách đánh giá -->
    <jsp:include page="_product_tabs.jsp"/>

    <!-- Gọi file hiển thị danh sách các sản phẩm liên quan ở cuối trang -->
    <jsp:include page="_product_related.jsp"/>

</div>
</main>

<c:set var="extraJs" value="/assets/js/pages/product-detail.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>