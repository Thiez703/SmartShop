<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- Thông tin sản phẩm được đánh giá -->
<div class="review-product">
    <div class="review-product-img">
        <img src="${pageContext.request.contextPath}${product.mainImageUrl}" alt="${product.name}"
             onerror="this.onerror=null;this.src='${noImg}'">
    </div>
    <div>
        <div class="review-product-name">${product.name}</div>
        <div class="review-product-cat">
            <i class="bi bi-tag me-1"></i>
            ${not empty product.category ? product.category.name : 'Sản phẩm'}
        </div>
    </div>
</div>