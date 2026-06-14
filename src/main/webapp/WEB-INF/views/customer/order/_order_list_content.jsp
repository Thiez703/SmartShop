<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>

<c:forEach var="order" items="${orders}">
    <div class="order-card">
        <div class="order-card-header">
            <div>
                <span class="order-code"><i class="bi bi-hash"></i>SS-${order.id}</span>
                <span class="order-date ms-2">${order.createdAt}</span>
            </div>
            <%-- Badge trạng thái --%>
            <c:choose>
                <c:when test="${order.status == 'PENDING'}">
                    <span class="status-badge badge-pending"><i class="bi bi-clock"></i>Chờ xác nhận</span>
                </c:when>
                <c:when test="${order.status == 'CONFIRMED'}">
                    <span class="status-badge badge-confirmed"><i class="bi bi-check-circle"></i>Đã xác nhận</span>
                </c:when>
                <c:when test="${order.status == 'SHIPPING'}">
                    <span class="status-badge badge-shipping"><i class="bi bi-truck"></i>Đang giao hàng</span>
                </c:when>
                <c:when test="${order.status == 'DELIVERED'}">
                    <span class="status-badge badge-delivered"><i class="bi bi-bag-check"></i>Đã giao hàng</span>
                </c:when>
                <c:when test="${order.status == 'CANCELLED'}">
                    <span class="status-badge badge-cancelled"><i class="bi bi-x-circle"></i>Đã hủy</span>
                </c:when>
            </c:choose>
        </div>

        <div class="order-card-body">
            <%-- Ảnh sản phẩm (tối đa 3) --%>
            <div class="order-product-imgs">
                <c:forEach var="detail" items="${order.orderDetails}" varStatus="ds">
                    <c:if test="${ds.index < 3}">
                    <div class="order-product-img">
                        <c:choose>
                            <c:when test="${not empty detail.product.images}">
                                <img src="${pageContext.request.contextPath}${detail.product.images[0].imageUrl}"
                                     alt="${detail.product.name}"
                                     onerror="this.onerror=null;this.src='${noImg}'">
                            </c:when>
                            <c:otherwise>
                                <img src="${noImg}" alt="${detail.product.name}">
                            </c:otherwise>
                        </c:choose>
                    </div>
                    </c:if>
                </c:forEach>
            </div>

            <%-- Thông tin sản phẩm --%>
            <div class="order-product-info">
                <c:set var="detailCount" value="${fn:length(order.orderDetails)}"/>
                <c:choose>
                    <c:when test="${detailCount > 0}">
                        <div class="order-product-name">
                            ${order.orderDetails[0].product.name}
                            <c:if test="${detailCount > 1}">
                                + ${detailCount - 1} sản phẩm khác
                            </c:if>
                        </div>
                        <div class="order-product-qty">Tổng ${detailCount} sản phẩm</div>
                    </c:when>
                    <c:otherwise>
                        <div class="order-product-name">Không có sản phẩm</div>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="order-total">
                <fmt:formatNumber value="${order.totalPrice}" type="number" groupingUsed="true"/>₫
            </div>
        </div>

        <div class="order-card-footer">
            <%-- Hủy đơn: chỉ khi PENDING hoặc CONFIRMED --%>
            <c:if test="${order.status == 'PENDING' or order.status == 'CONFIRMED'}">
                <button class="btn-cancel" data-order-id="${order.id}">
                    <i class="bi bi-x-circle me-1"></i>Hủy đơn
                </button>
            </c:if>
            <%-- Đã nhận: chỉ khi SHIPPING --%>
            <c:if test="${order.status == 'SHIPPING'}">
                <button class="btn-received" data-order-id="${order.id}">
                    <i class="bi bi-bag-check me-1"></i>Đã nhận hàng
                </button>
            </c:if>
            <a href="${ctx}/orders/detail?id=${order.id}" class="btn-detail">
                <i class="bi bi-eye me-1"></i>Xem chi tiết
            </a>
        </div>
    </div>
</c:forEach>