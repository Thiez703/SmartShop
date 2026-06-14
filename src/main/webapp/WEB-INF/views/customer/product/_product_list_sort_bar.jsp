<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!-- Sort bar -->
<div class="sort-bar">
    <div class="sort-bar-left">
        Hiển thị <strong>${fn:length(products)}</strong>
        <c:if test="${totalElements > 0}"> / ${totalElements}</c:if>
        sản phẩm
    </div>
    <div class="d-flex align-items-center gap-2">
        <label for="sortSelect" style="font-size:13px;color:var(--text-muted);white-space:nowrap;">Sắp xếp:</label>
        <select class="sort-select" id="sortSelect">
            <option value="popular"   ${sortBy == 'popular'   ? 'selected' : ''}>Phổ biến nhất</option>
            <option value="newest"    ${sortBy == 'newest'    ? 'selected' : ''}>Mới nhất</option>
            <option value="price_asc" ${sortBy == 'price_asc' ? 'selected' : ''}>Giá tăng dần</option>
            <option value="price_desc"${sortBy == 'price_desc'? 'selected' : ''}>Giá giảm dần</option>
            <option value="rating"    ${sortBy == 'rating'    ? 'selected' : ''}>Đánh giá cao nhất</option>
            <option value="sold"      ${sortBy == 'sold'      ? 'selected' : ''}>Bán chạy nhất</option>
        </select>
    </div>
</div>