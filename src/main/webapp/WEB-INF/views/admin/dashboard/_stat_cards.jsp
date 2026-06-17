<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!-- Stat cards -->
<div class="row g-3 mb-4">
    <div class="col-6 col-xl-3">
        <a href="${pageContext.request.contextPath}/admin/orders" style="text-decoration:none;">
            <div class="stat-card">
                <div class="stat-icon-wrap stat-icon-orange">
                    <i class="bi bi-bag-check-fill"></i>
                </div>
                <div class="stat-info">
                    <div class="stat-label">Tổng đơn hàng</div>
                    <div class="stat-number">
                        <fmt:formatNumber value="${totalOrders}" pattern="#,###"/>
                    </div>
                </div>
            </div>
        </a>
    </div>
    <div class="col-6 col-xl-3">
        <a href="${pageContext.request.contextPath}/admin/reports" style="text-decoration:none;">
            <div class="stat-card">
                <div class="stat-icon-wrap stat-icon-blue">
                    <i class="bi bi-graph-up-arrow"></i>
                </div>
                <div class="stat-info">
                    <div class="stat-label">Doanh thu tháng</div>
                    <div class="stat-number" style="font-size:18px;letter-spacing:-.5px;">
                        <fmt:formatNumber value="${monthlyRevenue}" pattern="#,###"/>₫
                    </div>
                </div>
            </div>
        </a>
    </div>
    <div class="col-6 col-xl-3">
        <a href="${pageContext.request.contextPath}/admin/users" style="text-decoration:none;">
            <div class="stat-card">
                <div class="stat-icon-wrap stat-icon-green">
                    <i class="bi bi-people-fill"></i>
                </div>
                <div class="stat-info">
                    <div class="stat-label">Khách hàng</div>
                    <div class="stat-number">
                        <fmt:formatNumber value="${totalCustomers}" pattern="#,###"/>
                    </div>
                </div>
            </div>
        </a>
    </div>
    <div class="col-6 col-xl-3">
        <a href="${pageContext.request.contextPath}/admin/products" style="text-decoration:none;">
            <div class="stat-card">
                <div class="stat-icon-wrap stat-icon-purple">
                    <i class="bi bi-box-seam-fill"></i>
                </div>
                <div class="stat-info">
                    <div class="stat-label">Sản phẩm</div>
                    <div class="stat-number">
                        <fmt:formatNumber value="${totalProducts}" pattern="#,###"/>
                    </div>
                </div>
            </div>
        </a>
    </div>
</div>
