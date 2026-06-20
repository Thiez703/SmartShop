<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Giỏ hàng — SmartShop" scope="request"/>
<c:set var="extraCss"  value="/assets/css/pages/cart.css" scope="request"/>
<c:set var="extraJs"   value="/assets/js/pages/cart.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<%-- Biến tiện ích --%>
<c:set var="ctx"       value="${pageContext.request.contextPath}" scope="request"/>
<c:set var="noImg"     value="${ctx}/assets/images/no-image.svg" scope="request"/>
<c:set var="itemCount" value="${fn:length(cartItems)}"/>

<main class="page-wrapper">
<div class="container">
    <form id="cartForm" method="GET" action="${ctx}/checkout"
          onsubmit="if(!this.querySelectorAll('input[name=selectedItems]:checked').length){alert('Vui lòng chọn ít nhất 1 sản phẩm để thanh toán.');return false;}">
    <div class="row g-4">

        <!-- CỘT TRÁI (8/12): danh sách sản phẩm -->
        <div class="col-lg-8">
            <div class="page-heading">
                <i class="bi bi-cart3"></i> Giỏ hàng
                <span class="count">${itemCount}</span>
            </div>

            <div class="cart-box">
                <c:choose>
                    <c:when test="${not empty cartItems}">
                        <!-- Gọi file hiển thị danh sách các sản phẩm đang có trong giỏ hàng -->
                        <jsp:include page="_cart_items.jsp"/>
                    </c:when>
                    <c:otherwise>
                        <!-- Gọi file hiển thị giao diện khi giỏ hàng chưa có sản phẩm nào -->
                        <jsp:include page="_cart_empty.jsp"/>
                    </c:otherwise>
                </c:choose>

                <div class="cart-footer">
                    <a href="${ctx}/products" class="btn-continue">
                        <i class="bi bi-arrow-left me-1"></i> Tiếp tục mua sắm
                    </a>
                </div>
            </div>
        </div>

        <!-- CỘT PHẢI (4/12): order summary -->
        <div class="col-lg-4">
            <!-- Gọi file hiển thị tóm tắt đơn hàng (tạm tính, phí ship, tổng cộng) và nút thanh toán -->
            <jsp:include page="_cart_summary.jsp"/>
        </div>

    </div>
    </form>
</div>
</main>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
