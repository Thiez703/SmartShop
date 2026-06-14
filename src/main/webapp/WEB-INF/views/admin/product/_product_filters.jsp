<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- ── Filter bar ── --%>
<form method="get" action="${pageContext.request.contextPath}/admin/products"
      class="filter-bar">
    <div class="search-wrap">
        <i class="bi bi-search"></i>
        <input type="text" name="keyword" class="filter-input"
               placeholder="Tìm kiếm sản phẩm..." value="${keyword}">
    </div>
    <select name="categoryId" class="filter-select" onchange="this.form.submit()">
        <option value="">Tất cả danh mục</option>
        <c:forEach var="cat" items="${categories}">
            <option value="${cat.id}" ${categoryId == cat.id ? 'selected' : ''}>
                <c:out value="${cat.name}"/>
            </option>
        </c:forEach>
    </select>
    <select name="status" class="filter-select" onchange="this.form.submit()">
        <option value="" ${empty status ? 'selected' : ''}>Tất cả trạng thái</option>
        <option value="active"   ${'active'   eq status ? 'selected' : ''}>Đang bán</option>
        <option value="inactive" ${'inactive' eq status ? 'selected' : ''}>Ngừng bán</option>
    </select>
    <button type="submit" class="btn-add" style="padding:8px 16px;font-size:13px;">
        <i class="bi bi-search me-1"></i>Tìm
    </button>
</form>