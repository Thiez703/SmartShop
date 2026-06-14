<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<div class="card-box" style="height:100%;">
    <div class="card-box-head">
        <div class="section-heading mb-0"><i class="bi bi-trophy text-primary"></i>Top bán chạy</div>
        <a href="${pageContext.request.contextPath}/admin/reports" class="btn-view-all">Chi tiết</a>
    </div>
    <div style="padding:16px 20px;">
        <c:forEach var="p" items="${topProducts}" varStatus="loop">
        <div class="top-prod-item">
            <div class="top-prod-img">
                <img src="${pageContext.request.contextPath}${p.mainImageUrl}" 
                     alt="${p.name}"
                     onerror="this.src='${pageContext.request.contextPath}/assets/images/no-image.svg'">
            </div>
            <div style="flex:1;min-width:0;">
                <div class="top-prod-name"><c:out value="${p.name}"/></div>
                <div class="top-prod-sold">Bán chạy #${loop.index + 1}</div>
                <div class="top-prod-bar"><div class="top-prod-fill" style="width:${100 - loop.index * 15}%;"></div></div>
            </div>
        </div>
        </c:forEach>
        <c:if test="${empty topProducts}">
            <div class="text-center py-4 text-muted">Chưa có dữ liệu bán hàng.</div>
        </c:if>
    </div>
</div>