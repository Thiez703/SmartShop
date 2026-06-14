<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- Tabs -->
<div class="report-tabs">
    <a href="?tab=revenue" class="report-tab ${'revenue' eq tab ? 'active' : ''}">
        <i class="bi bi-graph-up me-1"></i>Doanh thu
    </a>
    <a href="?tab=products" class="report-tab ${'products' eq tab ? 'active' : ''}">
        <i class="bi bi-trophy me-1"></i>Sản phẩm bán chạy
    </a>
    <a href="?tab=customers" class="report-tab ${'customers' eq tab ? 'active' : ''}">
        <i class="bi bi-people me-1"></i>Khách hàng
    </a>
</div>