<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!-- Product Grid -->
<div class="products-grid-wrap">
    <div class="row g-3">
        <c:choose>
            <c:when test="${not empty products}">
                <c:forEach var="product" items="${products}">
                    <div class="col-6 col-md-4">
                        <div class="product-card" onclick="location.href='${ctx}/product?id=${product.id}'">
                            <div class="product-img-wrap">
                                <c:choose>
                                    <c:when test="${not empty product.images}">
                                        <img src="${ctx}${product.images[0].imageUrl}"
                                             alt="${product.name}" loading="lazy"
                                             onerror="this.onerror=null;this.src='${noImg}'">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${noImg}" alt="${product.name}" loading="lazy">
                                    </c:otherwise>
                                </c:choose>
                                <span class="badge-new">Mới</span>
                                <button class="btn-wishlist" onclick="event.stopPropagation()" aria-label="Yêu thích">
                                    <i class="bi bi-heart"></i>
                                </button>
                                <c:choose>
                                    <c:when test="${empty sessionScope.sessionUser}">
                                        <c:url var="loginUrl" value="/login">
                                            <c:param name="redirect" value="/product?id=${product.id}"/>
                                        </c:url>
                                        <a href="${loginUrl}" class="btn-add-cart" onclick="event.stopPropagation()">
                                            <i class="bi bi-cart-plus me-1"></i> Thêm vào giỏ
                                        </a>
                                    </c:when>
                                    <c:otherwise>
                                        <form method="post" action="${ctx}/cart" style="display:contents" onclick="event.stopPropagation()">
                                            <input type="hidden" name="action" value="add">
                                            <input type="hidden" name="productId" value="${product.id}">
                                            <input type="hidden" name="quantity" value="1">
                                            <button type="submit" class="btn-add-cart">
                                                <i class="bi bi-cart-plus me-1"></i> Thêm vào giỏ
                                            </button>
                                        </form>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="product-info">
                                <span class="product-category">
                                    ${not empty product.category ? product.category.name : 'Sản phẩm'}
                                </span>
                                <div class="product-name">${product.name}</div>
                                <div class="product-rating">
                                    <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i>
                                    <i class="bi bi-star-half"></i>
                                    <span>(0)</span>
                                </div>
                                <div class="product-price-wrap">
                                    <span class="price-sale">
                                        <fmt:formatNumber value="${product.price}" type="number" groupingUsed="true"/>₫
                                    </span>
                                    <c:if test="${product.active}">
                                        <span class="tag-freeship">Freeship</span>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="col-12 text-center py-5">
                    <i class="bi bi-search" style="font-size:48px;color:var(--text-muted);"></i>
                    <p class="mt-3" style="color:var(--text-muted);font-size:15px;">Không tìm thấy sản phẩm phù hợp.</p>
                    <a href="${ctx}/products" class="btn btn-outline-primary btn-sm" style="border-radius:20px;">
                        Xem tất cả sản phẩm
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>