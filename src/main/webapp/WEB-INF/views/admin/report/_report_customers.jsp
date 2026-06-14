<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!-- Tab: Khách hàng -->
<div class="tab-content-custom ${'customers' eq tab ? 'show' : ''}" id="tab-customers">
    <div class="row g-3 mb-3">
        <div class="col-md-4">
            <div class="stat-card">
                <div class="stat-number">
                    <fmt:formatNumber value="${totalCustomers}" pattern="#,###"/>
                </div>
                <div class="stat-label"><i class="bi bi-people me-1"></i>Tổng khách hàng</div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stat-card">
                <div class="stat-number" style="color:#2E7D32;">
                    +<fmt:formatNumber value="${newCustomersMonth}" pattern="#,###"/>
                </div>
                <div class="stat-label"><i class="bi bi-person-plus me-1"></i>Mới tháng này</div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stat-card">
                <div class="stat-number">
                    <fmt:formatNumber value="${customersWithOrders}" pattern="#,###"/>
                </div>
                <div class="stat-label"><i class="bi bi-bag me-1"></i>Khách có đơn hàng</div>
            </div>
        </div>
    </div>
</div>