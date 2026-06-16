<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<section class="products-section" aria-label="Sản phẩm nổi bật">
    <div class="container">

        <div class="d-flex align-items-start flex-column flex-sm-row
                     justify-content-sm-between gap-3 mb-1">
            <div>
                <h2 class="section-title">Sản phẩm <span>nổi bật</span></h2>
                <div class="accent-bar"></div>
            </div>
            <div class="section-tabs" role="tablist">
                <button class="tab-btn active" data-filter="all"         role="tab">Tất cả</button>
                <button class="tab-btn"         data-filter="newest"      role="tab">Mới nhất</button>
                <button class="tab-btn"         data-filter="bestseller"  role="tab">Bán chạy</button>
                <button class="tab-btn"         data-filter="good-price"  role="tab">Giá tốt</button>
            </div>
        </div>

        <%-- Skeleton khi chưa có data --%>
        <c:if test="${empty products}">
            <div class="skeleton-grid">
                <div class="row products-grid">
                    <c:forEach begin="1" end="8" var="sk">
                        <div class="col-6 col-md-4 col-lg-3">
                            <div class="skeleton-card">
                                <div class="skeleton skeleton-img"></div>
                                <div class="skeleton skeleton-text w-80"></div>
                                <div class="skeleton skeleton-text w-60"></div>
                                <div class="skeleton skeleton-text w-40" style="margin-bottom:12px;"></div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </c:if>

        <%-- Product Grid --%>
        <c:if test="${not empty products}">
            <div class="real-product-grid">
                <div class="row products-grid">
                    <c:forEach var="product" items="${products}">
                        <div class="col-6 col-md-4 col-lg-3">
                            <div class="product-card"
                                 onclick="location.href='${pageContext.request.contextPath}/product?id=${product.id}'">

                                <div class="product-img-wrap">
                                    <img src="${pageContext.request.contextPath}${product.mainImageUrl}"
                                         alt="${product.name}" loading="lazy"
                                         onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/images/no-image.svg'">
                                    <span class="badge-new">Mới</span>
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
                                    <h3 class="product-name">${product.name}</h3>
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
                                        <span class="tag-freeship">Freeship</span>
                                    </div>
                                </div>

                            </div>
                        </div>
                    </c:forEach>
                </div>

                <div class="text-center mt-4 mb-2">
                    <a href="${pageContext.request.contextPath}/products"
                       class="btn btn-outline-primary px-4 py-2"
                       style="border-radius:24px;font-weight:600;font-size:14px;">
                        Xem tất cả sản phẩm <i class="bi bi-arrow-right ms-1"></i>
                    </a>
                </div>
            </div>
        </c:if>

    </div>
</section>
