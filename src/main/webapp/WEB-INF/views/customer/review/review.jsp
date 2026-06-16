<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Đánh giá sản phẩm — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/review.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<c:set var="ctx"   value="${pageContext.request.contextPath}" scope="request"/>
<c:set var="noImg" value="${ctx}/assets/images/no-image.svg" scope="request"/>

<main class="page-wrapper">
<div class="container">
    <div class="review-card">
        <div class="review-card-title"><i class="bi bi-star me-2"></i>Đánh giá sản phẩm</div>

        <!-- Gọi file hiển thị thông tin tóm tắt của sản phẩm đang được đánh giá -->
        <jsp:include page="_review_product_info.jsp"/>

        <c:if test="${not empty errorMsg}">
        <div class="alert alert-danger d-flex align-items-center gap-2 mb-3" style="border-radius:10px;font-size:13px;">
            <i class="bi bi-exclamation-circle-fill"></i> ${errorMsg}
        </div>
        </c:if>

        <!-- Gọi file chứa form nhập nội dung đánh giá, chọn sao và tải ảnh -->
        <jsp:include page="_review_form.jsp"/>

        <!-- Gọi file hiển thị giao diện thông báo khi đã gửi đánh giá thành công -->
        <jsp:include page="_review_success.jsp"/>
    </div>
</div>
</main>

<c:set var="extraJs" value="/assets/js/pages/review.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>