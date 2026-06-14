<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- Qty + Add to Cart -->
<c:choose>
    <c:when test="${empty sessionScope.sessionUser}">
        <c:url var="loginUrl" value="/login">
            <c:param name="redirect" value="/product?id=${product.id}"/>
        </c:url>
        <div class="qty-wrap">
            <span class="qty-label">Số lượng:</span>
            <button type="button" class="qty-btn minus" onclick="changeQty(-1)" aria-label="Giảm"><i class="bi bi-dash"></i></button>
            <input type="number" class="qty-input" id="qtyInput" value="1" min="1"
                   max="${product.stockQuantity > 0 ? product.stockQuantity : 1}">
            <button type="button" class="qty-btn plus" onclick="changeQty(1)" aria-label="Tăng"><i class="bi bi-plus"></i></button>
        </div>
        <div class="action-btns">
            <a href="${loginUrl}" class="btn-add-to-cart">
                <i class="bi bi-cart-plus me-2"></i>Thêm vào giỏ
            </a>
            <a href="${loginUrl}" class="btn-buy-now">
                <i class="bi bi-bag-check me-2"></i>Mua ngay
            </a>
        </div>
    </c:when>
    <c:otherwise>
        <form method="post" action="${ctx}/cart" id="cartForm">
            <input type="hidden" name="action" value="add">
            <input type="hidden" name="productId" value="${product.id}">
            <div class="qty-wrap">
                <span class="qty-label">Số lượng:</span>
                <button type="button" class="qty-btn minus" onclick="changeQty(-1)" aria-label="Giảm"><i class="bi bi-dash"></i></button>
                <input type="number" class="qty-input" id="qtyInput" name="quantity" value="1" min="1"
                       max="${product.stockQuantity > 0 ? product.stockQuantity : 1}">
                <button type="button" class="qty-btn plus" onclick="changeQty(1)" aria-label="Tăng"><i class="bi bi-plus"></i></button>
            </div>
            <div class="action-btns">
                <button type="submit" class="btn-add-to-cart" ${product.stockQuantity <= 0 ? 'disabled' : ''}>
                    <i class="bi bi-cart-plus me-2"></i>Thêm vào giỏ
                </button>
                <button type="button" class="btn-buy-now" onclick="buyNow(${product.id})">
                    <i class="bi bi-bag-check me-2"></i>Mua ngay
                </button>
            </div>
        </form>
    </c:otherwise>
</c:choose>

<div class="guarantee-note">
    <i class="bi bi-shield-check me-2 text-success"></i>
    Bảo đảm chính hãng — Đổi trả 7 ngày — Bảo hành 12 tháng
</div>