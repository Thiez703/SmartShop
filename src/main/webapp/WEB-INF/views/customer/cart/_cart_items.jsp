<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!-- Header select-all -->
<div class="cart-header">
    <label>
        <input type="checkbox" id="checkAll" onchange="toggleAll(this)">
        Chọn tất cả (${itemCount} sản phẩm)
    </label>
</div>

<c:forEach var="item" items="${cartItems}">
    <div class="cart-item"
         data-cart-item-id="${item.id}"
         data-price="${item.product.price}"
         id="cart-row-${item.id}">

        <!-- Checkbox -->
        <div class="cart-item-check">
            <input type="checkbox" class="item-check"
                   name="selectedItems" value="${item.id}" checked>
        </div>

        <!-- Ảnh sản phẩm -->
        <div class="cart-img">
            <a href="${ctx}/product?id=${item.product.id}">
                <img src="${ctx}${item.product.mainImageUrl}"
                     alt="${item.product.name}"
                     onerror="this.onerror=null;this.src='${noImg}'">
            </a>
        </div>

        <!-- Tên + danh mục -->
        <div class="cart-item-info">
            <a href="${ctx}/product?id=${item.product.id}"
               class="cart-item-name"
               style="text-decoration:none;color:inherit;">
                ${item.product.name}
            </a>
            <div class="cart-item-cat">
                <i class="bi bi-tag me-1"></i>
                <c:choose>
                    <c:when test="${not empty item.product.category}">
                        ${item.product.category.name}
                    </c:when>
                    <c:otherwise>Sản phẩm</c:otherwise>
                </c:choose>
            </div>
        </div>

        <!-- Đơn giá -->
        <div class="cart-unit-price">
            <fmt:formatNumber value="${item.product.price}"
                              type="number" groupingUsed="true"/>₫
        </div>

        <!-- Số lượng +/- -->
        <div class="qty-control">
            <button type="button" class="qty-btn-sm minus"
                    onclick="changeCartQty(this,-1)" aria-label="Giảm">
                <i class="bi bi-dash"></i>
            </button>
            <input type="number" class="qty-input-sm"
                   value="${item.quantity}" min="1" max="99"
                   data-item-id="${item.id}">
            <button type="button" class="qty-btn-sm plus"
                    onclick="changeCartQty(this,1)" aria-label="Tăng">
                <i class="bi bi-plus"></i>
            </button>
        </div>

        <!-- Thành tiền -->
        <div class="cart-subtotal">
            <fmt:formatNumber value="${item.product.price * item.quantity}"
                              type="number" groupingUsed="true"/>₫
        </div>

        <!-- Nút xóa -->
        <button type="button" class="btn-delete"
                title="Xóa sản phẩm" aria-label="Xóa sản phẩm"
                data-item-id="${item.id}">
            <i class="bi bi-trash3"></i>
        </button>
    </div>
</c:forEach>