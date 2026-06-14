<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!-- Related products -->
<c:if test="${not empty relatedProducts}">
<div class="related-section">
    <div class="section-title">Sản phẩm <span>liên quan</span></div>
    <div class="row g-3">
        <c:forEach var="related" items="${relatedProducts}">
        <div class="col-6 col-md-3">
            <div class="related-card" onclick="location.href='${ctx}/product?id=${related.id}'">
                <div class="related-img">
                    <c:choose>
                        <c:when test="${not empty related.images}">
                            <img src="${ctx}${related.images[0].imageUrl}" alt="${related.name}" loading="lazy"
                                 onerror="this.onerror=null;this.src='${noImg}'">
                        </c:when>
                        <c:otherwise>
                            <img src="${noImg}" alt="${related.name}" loading="lazy">
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="related-info">
                    <div class="related-name">${related.name}</div>
                    <div class="product-price-wrap mt-1">
                        <span class="price-sale" style="font-size:15px;">
                            <fmt:formatNumber value="${related.price}" type="number" groupingUsed="true"/>₫
                        </span>
                    </div>
                </div>
            </div>
        </div>
        </c:forEach>
    </div>
</div>
</c:if>