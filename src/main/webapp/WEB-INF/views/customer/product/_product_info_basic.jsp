<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="product-detail-name">${product.name}</div>

<div class="product-meta">
    <div class="rating-stars">
        <c:forEach begin="1" end="5" var="star">
            <c:choose>
                <c:when test="${star <= avgRating}"><i class="bi bi-star-fill"></i></c:when>
                <c:when test="${star - 0.5 <= avgRating}"><i class="bi bi-star-half"></i></c:when>
                <c:otherwise><i class="bi bi-star"></i></c:otherwise>
            </c:choose>
        </c:forEach>
    </div>
    <span class="rating-count">
        <c:choose>
            <c:when test="${totalReviews > 0}">${avgRating} (${totalReviews} đánh giá)</c:when>
            <c:otherwise>Chưa có đánh giá</c:otherwise>
        </c:choose>
    </span>
</div>

<div class="price-block">
    <span class="price-sale">
        <fmt:formatNumber value="${product.price}" type="number" groupingUsed="true"/>₫
    </span>
</div>

<div class="product-tags">
    <span class="product-tag tag-ship"><i class="bi bi-truck-front-fill"></i> Freeship toàn quốc</span>
    <c:choose>
        <c:when test="${product.stockQuantity > 0}">
            <span class="product-tag tag-stock">
                <i class="bi bi-check-circle-fill"></i> Còn hàng (${product.stockQuantity} sp)
            </span>
        </c:when>
        <c:otherwise>
            <span class="product-tag" style="background:#fff0f0;color:#c62828;">
                <i class="bi bi-x-circle-fill"></i> Hết hàng
            </span>
        </c:otherwise>
    </c:choose>
</div>

<c:if test="${not empty product.description}">
    <div class="product-desc-short">${product.description}</div>
</c:if>