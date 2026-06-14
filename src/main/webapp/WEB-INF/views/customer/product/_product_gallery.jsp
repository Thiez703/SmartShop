<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- Gallery (col 5) -->
<div class="col-lg-5">
    <div class="gallery-main" id="galleryMain">
        <%-- Ảnh chính --%>
        <c:choose>
            <c:when test="${not empty product.images}">
                <img id="mainImg" src="${ctx}${product.images[0].imageUrl}" alt="${product.name}"
                     onerror="this.onerror=null;this.src='${noImg}'">
            </c:when>
            <c:otherwise>
                <img id="mainImg" src="${noImg}" alt="${product.name}">
            </c:otherwise>
        </c:choose>
        <button class="gallery-nav prev" onclick="changeImg(-1)" aria-label="Ảnh trước"><i class="bi bi-chevron-left"></i></button>
        <button class="gallery-nav next" onclick="changeImg(1)"  aria-label="Ảnh tiếp"><i class="bi bi-chevron-right"></i></button>
    </div>
    <%-- Thumbnails --%>
    <div class="gallery-thumbs">
        <c:choose>
            <c:when test="${not empty product.images}">
                <c:forEach var="img" items="${product.images}" varStatus="vs">
                    <div class="gallery-thumb ${vs.first ? 'active' : ''}"
                         onclick="setImg(${vs.index}, this)">
                        <img src="${ctx}${img.imageUrl}" alt="thumb${vs.index + 1}"
                             onerror="this.onerror=null;this.src='${noImg}'">
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <div class="gallery-thumb active">
                    <img src="${noImg}" alt="no image">
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>