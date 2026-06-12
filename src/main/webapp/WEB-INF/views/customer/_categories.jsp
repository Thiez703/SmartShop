<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<section class="categories-section" aria-label="Danh mục sản phẩm">
    <div class="container">
        <h2 class="section-title">Danh mục <span>sản phẩm</span></h2>
        <div class="accent-bar"></div>

        <div class="category-scroll" role="list">
            <c:choose>
                <c:when test="${not empty categories}">
                    <c:forEach var="cat" items="${categories}">
                        <a href="${pageContext.request.contextPath}/products?categoryId=${cat.id}"
                           class="category-card" role="listitem">
                            <i class="bi ${cat.icon} cat-icon"></i>
                            <span class="cat-name">${cat.name}</span>
                        </a>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/products" class="category-card" role="listitem">
                        <i class="bi bi-grid-fill cat-icon"></i>
                        <span class="cat-name">Tất cả sản phẩm</span>
                    </a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</section>
