<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="SmartShop — Trang chủ" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main>
    <!-- Gọi file hiển thị Banner quảng cáo chính của trang chủ -->
    <jsp:include page="_banner.jsp"/>
    
    <!-- Gọi file hiển thị các con số thống kê ấn tượng của hệ thống -->
    <jsp:include page="_stats.jsp"/>
    
    <!-- Gọi file hiển thị danh sách các danh mục sản phẩm nổi bật -->
    <jsp:include page="_categories.jsp"/>
    
    <!-- Gọi file hiển thị khu vực sản phẩm Flash Sale (giảm giá chớp nhoáng) -->
    <jsp:include page="_flash-sale.jsp"/>
    
    <!-- Gọi file hiển thị danh sách tất cả sản phẩm hiện có -->
    <jsp:include page="_products.jsp"/>
</main>

<c:set var="extraJs" value="/assets/js/pages/home.js" scope="request"/>
<style>
    /* Ẩn nút back to top ở trang home theo yêu cầu */
    #backToTop {
        display: none !important;
    }
</style>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
