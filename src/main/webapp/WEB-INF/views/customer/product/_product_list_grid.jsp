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
                            <img src="${ctx}${product.mainImageUrl}"
                                 alt="${product.name}" loading="lazy"
                                 onerror="this.onerror=null;this.src='${noImg}'">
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
                                        <button class="btn-add-cart"
                                                data-id="${product.id}"
                                                data-name="${product.name}"
                                                onclick="event.stopPropagation(); addToCart(event, this)">
                                            <i class="bi bi-cart-plus me-1"></i> Thêm vào giỏ
                                        </button>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <div class="product-info">
                                <span class="product-category">
                                    ${not empty product.category ? product.category.name : 'Sản phẩm'}
                                </span>
                                <div class="product-name">${product.name}</div>
                                <div class="product-rating">
                                    <c:set var="avgRating" value="${avgRatingMap[product.id] != null ? avgRatingMap[product.id] : 0}"/>
                                    <c:forEach begin="1" end="5" var="star">
                                        <c:choose>
                                            <c:when test="${star <= avgRating}"><i class="bi bi-star-fill"></i></c:when>
                                            <c:when test="${star - 0.5 <= avgRating}"><i class="bi bi-star-half"></i></c:when>
                                            <c:otherwise><i class="bi bi-star"></i></c:otherwise>
                                        </c:choose>
                                    </c:forEach>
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