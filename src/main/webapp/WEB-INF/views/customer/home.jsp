<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="SmartShop — Trang chủ" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main>
    <jsp:include page="/WEB-INF/views/customer/_banner.jsp"/>
    <jsp:include page="/WEB-INF/views/customer/_stats.jsp"/>
    <jsp:include page="/WEB-INF/views/customer/_categories.jsp"/>
    <jsp:include page="/WEB-INF/views/customer/_flash-sale.jsp"/>
    <jsp:include page="/WEB-INF/views/customer/_products.jsp"/>
</main>

<c:set var="extraJs" value="/assets/js/pages/home.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
