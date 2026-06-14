<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- Pagination -->
<c:if test="${totalPages > 1}">
<div class="paging">
    <button class="page-btn ${currentPage <= 1 ? 'disabled' : ''}"
            onclick="goPage(1)">|&lt;</button>
    <button class="page-btn ${currentPage <= 1 ? 'disabled' : ''}"
            onclick="goPage(${currentPage - 1})">&lt;</button>

    <c:forEach begin="1" end="${totalPages}" var="p">
        <c:choose>
            <c:when test="${p == currentPage}">
                <button class="page-btn active">${p}</button>
            </c:when>
            <c:when test="${p == 1 or p == totalPages
                            or (p >= currentPage - 2 and p <= currentPage + 2)}">
                <button class="page-btn" onclick="goPage(${p})">${p}</button>
            </c:when>
            <c:when test="${(p == currentPage - 3 and currentPage > 4)
                            or (p == currentPage + 3 and currentPage < totalPages - 3)}">
                <span class="page-btn" style="pointer-events:none;border:none;">…</span>
            </c:when>
        </c:choose>
    </c:forEach>

    <button class="page-btn ${currentPage >= totalPages ? 'disabled' : ''}"
            onclick="goPage(${currentPage + 1})">&gt;</button>
    <button class="page-btn ${currentPage >= totalPages ? 'disabled' : ''}"
            onclick="goPage(${totalPages})">&gt;|</button>
</div>
</c:if>