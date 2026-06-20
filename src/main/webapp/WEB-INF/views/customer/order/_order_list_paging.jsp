<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- Phân trang đơn hàng — dùng <a href> để không cần JS --%>
<c:if test="${totalPages > 1}">
<%-- Xây dựng base URL giữ nguyên status filter --%>
<c:set var="pageBase">${ctx}/orders?<c:if test="${not empty statusFilter}">status=${statusFilter}&amp;</c:if>page=</c:set>
<div class="paging" style="justify-content:center;margin-top:20px;">
    <c:choose>
        <c:when test="${currentPage <= 1}">
            <span class="page-btn disabled" style="pointer-events:none;opacity:.5;">|&lt;</span>
            <span class="page-btn disabled" style="pointer-events:none;opacity:.5;">&lt;</span>
        </c:when>
        <c:otherwise>
            <a class="page-btn" href="${pageBase}1">|&lt;</a>
            <a class="page-btn" href="${pageBase}${currentPage - 1}">&lt;</a>
        </c:otherwise>
    </c:choose>

    <c:forEach begin="1" end="${totalPages}" var="p">
        <c:choose>
            <c:when test="${p == currentPage}">
                <span class="page-btn active">${p}</span>
            </c:when>
            <c:when test="${p == 1 or p == totalPages or (p >= currentPage-2 and p <= currentPage+2)}">
                <a class="page-btn" href="${pageBase}${p}">${p}</a>
            </c:when>
            <c:when test="${(p == currentPage-3 and currentPage > 4) or (p == currentPage+3 and currentPage < totalPages-3)}">
                <span class="page-btn" style="pointer-events:none;border:none;">…</span>
            </c:when>
        </c:choose>
    </c:forEach>

    <c:choose>
        <c:when test="${currentPage >= totalPages}">
            <span class="page-btn disabled" style="pointer-events:none;opacity:.5;">&gt;</span>
            <span class="page-btn disabled" style="pointer-events:none;opacity:.5;">&gt;|</span>
        </c:when>
        <c:otherwise>
            <a class="page-btn" href="${pageBase}${currentPage + 1}">&gt;</a>
            <a class="page-btn" href="${pageBase}${totalPages}">&gt;|</a>
        </c:otherwise>
    </c:choose>
</div>
</c:if>
