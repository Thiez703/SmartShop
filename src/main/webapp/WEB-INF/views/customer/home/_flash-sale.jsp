<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<section class="flash-sale-section" aria-label="Flash Sale">
    <div class="container">
        <div class="flash-sale-header">
            <span class="flash-sale-title"><i class="bi bi-lightning-charge-fill me-1"></i> FLASH SALE</span>
            <div class="countdown-wrap" aria-live="polite" aria-label="Đếm ngược thời gian">
                <span class="countdown-label">Kết thúc sau</span>
                <span class="countdown-block" id="cd-h">00</span>
                <span class="countdown-sep">:</span>
                <span class="countdown-block" id="cd-m">00</span>
                <span class="countdown-sep">:</span>
                <span class="countdown-block" id="cd-s">00</span>
            </div>
        </div>
        <div class="row g-2">
            <c:choose>
                <c:when test="${not empty saleProducts}">
                    <c:forEach var="product" items="${saleProducts}" varStatus="s">
                        <c:if test="${s.index < 4}">
                            <div class="col-6 col-md-3">
                                <div class="flash-product-card"
                                     onclick="location.href='${pageContext.request.contextPath}/product?id=${product.id}'">
                                    <div class="product-img-wrap">
                                        <c:choose>
                                            <c:when test="${not empty product.images}">
                                                <img src="${pageContext.request.contextPath}${product.images[0].imageUrl}"
                                                     alt="${product.name}" loading="lazy"
                                                     onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/images/no-image.svg'">
                                            </c:when>
                                            <c:otherwise>
                                                <img src="${pageContext.request.contextPath}/assets/images/no-image.svg"
                                                     alt="${product.name}" loading="lazy">
                                            </c:otherwise>
                                        </c:choose>
                                        <span class="flash-discount-badge">SALE</span>
                                    </div>
                                    <div class="card-body">
                                        <p class="product-name mb-1">${product.name}</p>
                                        <div class="product-price-wrap">
                                            <span class="price-sale">
                                                <fmt:formatNumber value="${product.price}" type="number" groupingUsed="true"/>₫
                                            </span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:if>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <c:forEach begin="1" end="4" var="sk">
                        <div class="col-6 col-md-3">
                            <div class="flash-product-card">
                                <div class="product-img-wrap">
                                    <div class="skeleton skeleton-img" style="height:160px;border-radius:10px;"></div>
                                </div>
                                <div class="card-body">
                                    <div class="skeleton skeleton-text w-80" style="height:14px;margin-bottom:8px;"></div>
                                    <div class="skeleton skeleton-text w-50" style="height:16px;"></div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</section>
