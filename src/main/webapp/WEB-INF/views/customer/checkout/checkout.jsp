<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Thanh toán — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/checkout.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<c:set var="ctx"   value="${pageContext.request.contextPath}" scope="request"/>
<c:set var="noImg" value="${ctx}/assets/images/no-image.svg" scope="request"/>

<main class="page-wrapper">
<div class="container">

    <!-- Gọi file hiển thị thanh tiến trình thanh toán (Địa chỉ -> Xác nhận -> Hoàn tất) -->
    <jsp:include page="_stepper.jsp"/>

    <c:if test="${not empty errorMsg}">
        <div class="alert alert-danger" style="border-radius:12px;font-size:14px;margin-bottom:16px;">
            <i class="bi bi-exclamation-circle me-2"></i>${errorMsg}
        </div>
    </c:if>

    <form id="checkoutForm" method="post" action="${ctx}/checkout">
        <%-- Truyền lại selectedItems để doPost biết item nào tạo OrderDetail --%>
        <c:forEach var="sid" items="${selectedIds}">
            <input type="hidden" name="selectedItems" value="${sid}">
        </c:forEach>
        <div class="row g-4">
            <!-- Left col (7) -->
            <div class="col-lg-7">
                <!-- Gọi file hiển thị danh sách địa chỉ giao hàng để người dùng chọn -->
                <jsp:include page="_address_section.jsp"/>

                <!-- Gọi file hiển thị phương thức thanh toán (mặc định là COD) -->
                <jsp:include page="_payment_section.jsp"/>

                <!-- Gọi file chứa ô nhập ghi chú đơn hàng cho shipper -->
                <jsp:include page="_note_section.jsp"/>
            </div>

            <!-- Right col (5) -->
            <!-- Gọi file hiển thị tóm tắt các sản phẩm đang mua và tổng tiền chốt đơn -->
            <jsp:include page="_order_summary.jsp"/>
        </div>
    </form>
</div>
</main>

<c:set var="extraJs" value="/assets/js/pages/checkout.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>