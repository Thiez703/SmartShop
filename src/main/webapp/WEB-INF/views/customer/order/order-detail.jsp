<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Chi tiết đơn hàng — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/order-detail.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<c:set var="ctx"   value="${pageContext.request.contextPath}" scope="request"/>
<c:set var="noImg" value="${ctx}/assets/images/no-image.svg" scope="request"/>
<c:set var="s"     value="${order.status}"/>

<%-- Tính class cho từng bước của stepper dựa trên trạng thái đơn hàng --%>
<c:set var="step1Class" value="active"/>
<c:set var="step2Class" value=""/>
<c:set var="step3Class" value=""/>
<c:set var="step4Class" value=""/>
<c:if test="${s == 'CONFIRMED' or s == 'SHIPPING' or s == 'DELIVERED' or s == 'CANCELLED'}">
    <c:set var="step1Class" value="done"/>
</c:if>
<c:if test="${s == 'CONFIRMED'}">
    <c:set var="step2Class" value="active"/>
</c:if>
<c:if test="${s == 'SHIPPING' or s == 'DELIVERED'}">
    <c:set var="step2Class" value="done"/>
</c:if>
<c:if test="${s == 'SHIPPING'}">
    <c:set var="step3Class" value="active"/>
</c:if>
<c:if test="${s == 'DELIVERED'}">
    <c:set var="step3Class" value="done"/>
    <c:set var="step4Class" value="done"/>
</c:if>

<main class="page-wrapper">
<div class="container">
    <!-- Gọi file hiển thị tiêu đề, mã đơn hàng và Badge trạng thái hiện tại -->
    <jsp:include page="_order_detail_header.jsp"/>

    <!-- Gọi file hiển thị thanh tiến trình đơn hàng và lý do hủy nếu có -->
    <jsp:include page="_order_detail_stepper.jsp"/>

    <div class="row g-4">
        <!-- Left (8) -->
        <div class="col-lg-8">
            <!-- Gọi file hiển thị bảng danh sách các sản phẩm và giá tiền trong đơn hàng -->
            <jsp:include page="_order_detail_products.jsp"/>

            <!-- Gọi file hiển thị thông tin Giao hàng và phương thức Thanh toán -->
            <jsp:include page="_order_detail_info.jsp"/>
        </div>

        <!-- Right (4) -->
        <div class="col-lg-4">
            <!-- Gọi file hiển thị bảng tóm tắt giá và các nút hành động (Hủy đơn, Đã nhận hàng) -->
            <jsp:include page="_order_detail_summary.jsp"/>
        </div>
    </div>
</div>
</main>

<!-- Gọi file chứa mã nguồn Modal để nhập lý do khi người dùng nhấn "Hủy đơn hàng" -->
<jsp:include page="_order_detail_modal.jsp"/>

<c:set var="extraJs" value="/assets/js/pages/order-detail.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>