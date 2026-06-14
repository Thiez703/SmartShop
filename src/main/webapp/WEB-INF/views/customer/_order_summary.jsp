<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!-- Right col (5) — chỉ hiện khi có sản phẩm -->
<c:if test="${not empty cartItems}">
    <div class="col-lg-5">
        <div class="summary-box">
            <div class="summary-title"><i class="bi bi-bag me-2"></i>Sản phẩm đặt hàng</div>

            <c:forEach var="item" items="${cartItems}">
                <div class="order-item">
                    <div class="order-item-img">
                        <img src="${pageContext.request.contextPath}${item.product.mainImageUrl}"
                             alt="${item.product.name}"
                             onerror="this.onerror=null;this.src='${noImg}'">
                    </div>
                    <div class="flex-grow-1">
                        <div class="order-item-name">${item.product.name}</div>
                        <div class="order-item-qty">x${item.quantity}</div>
                    </div>
                    <div class="order-item-price">
                        <fmt:formatNumber value="${item.product.price * item.quantity}"
                                          type="number" groupingUsed="true"/>₫
                    </div>
                </div>
            </c:forEach>

            <hr>
            <div class="summary-row">
                <span class="label">Tạm tính</span>
                <span><fmt:formatNumber value="${cartTotal}" type="number" groupingUsed="true"/>₫</span>
            </div>
            <div class="summary-row">
                <span class="label">Phí vận chuyển</span>
                <span style="color:#2E7D32;">Miễn phí</span>
            </div>
            <div class="summary-row total">
                <span class="label" style="font-weight:700;">Tổng cộng</span>
                <span class="value">
                    <fmt:formatNumber value="${cartTotal}" type="number" groupingUsed="true"/>₫
                </span>
            </div>
            <button type="submit" class="btn-order">
                <i class="bi bi-bag-check me-2"></i>Đặt hàng
            </button>
        </div>
    </div>
</c:if>