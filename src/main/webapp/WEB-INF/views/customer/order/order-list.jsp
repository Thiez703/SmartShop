<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Đơn hàng của tôi — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/order-list.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<c:set var="ctx"   value="${pageContext.request.contextPath}" scope="request"/>
<c:set var="noImg" value="${ctx}/assets/images/no-image.svg" scope="request"/>

<main class="page-wrapper">
<div class="container" style="max-width:800px;">
    <div class="page-heading">
        <i class="bi bi-receipt"></i> Đơn hàng của tôi
    </div>

    <!-- Gọi file hiển thị các Tab lọc đơn hàng theo trạng thái (Tất cả, Chờ xác nhận, Đang giao...) -->
    <jsp:include page="_order_list_tabs.jsp"/>

    <c:choose>
        <c:when test="${not empty orders}">
            <!-- Gọi file hiển thị danh sách các thẻ đơn hàng đã đặt -->
            <jsp:include page="_order_list_content.jsp"/>

            <!-- Gọi file hiển thị thanh phân trang danh sách đơn hàng -->
            <jsp:include page="_order_list_paging.jsp"/>
        </c:when>

        <%-- Không có đơn hàng --%>
        <c:otherwise>
            <!-- Gọi file hiển thị giao diện khi người dùng chưa từng đặt đơn hàng nào -->
            <jsp:include page="_order_list_empty.jsp"/>
        </c:otherwise>
    </c:choose>

</div>
</main>

<c:set var="extraJs" value="/assets/js/pages/order-list.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>