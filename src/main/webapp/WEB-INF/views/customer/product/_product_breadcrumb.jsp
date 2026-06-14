<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- Breadcrumb -->
<nav aria-label="breadcrumb" class="mb-4">
    <ol class="breadcrumb">
        <li class="breadcrumb-item"><a href="${ctx}/"><i class="bi bi-house-door me-1"></i>Trang chủ</a></li>
        <li class="breadcrumb-item"><a href="${ctx}/products">Sản phẩm</a></li>
        <c:if test="${not empty product.category}">
            <li class="breadcrumb-item">
                <a href="${ctx}/products?categoryId=${product.category.id}">${product.category.name}</a>
            </li>
        </c:if>
        <li class="breadcrumb-item active" style="font-size:13px;">${product.name}</li>
    </ol>
</nav>