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
                        <img src="${pageContext.request.contextPath}${detail.product.mainImageUrl}"
                             alt="${detail.product.name}"
                             onerror="this.onerror=null;this.src='${noImg}'">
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
            <%-- Hủy đơn: chỉ khi PENDING hoặc CONFIRMED — mở modal, form POST trong modal --%>
            <c:if test="${order.status == 'PENDING' or order.status == 'CONFIRMED'}">
                <button class="btn-cancel" data-bs-toggle="modal" data-bs-target="#cancelModal${order.id}">
                    <i class="bi bi-x-circle me-1"></i>Hủy đơn
                </button>
            </c:if>
            <%-- Đã nhận: chỉ khi SHIPPING — inline form POST --%>
            <c:if test="${order.status == 'SHIPPING'}">
                <form method="POST" action="${ctx}/orders/detail" style="display:inline">
                    <input type="hidden" name="orderId" value="${order.id}">
                    <input type="hidden" name="action" value="confirm_received">
                    <button type="submit" class="btn-received"
                            onclick="return confirm('Xác nhận bạn đã nhận được đơn hàng #${order.id}?')">
                        <i class="bi bi-bag-check me-1"></i>Đã nhận hàng
                    </button>
                </form>
            </c:if>
            <a href="${ctx}/orders/detail?id=${order.id}" class="btn-detail">
                <i class="bi bi-eye me-1"></i>Xem chi tiết
            </a>
        </div>
    </div>

    <%-- Modal hủy đơn riêng cho từng đơn hàng (không cần JS để điền orderId) --%>
    <c:if test="${order.status == 'PENDING' or order.status == 'CONFIRMED'}">
    <div class="modal fade" id="cancelModal${order.id}" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered" style="max-width:440px;">
            <div class="modal-content" style="border-radius:16px;border:none;">
                <div class="modal-header border-0 pb-0">
                    <h5 class="modal-title fw-700">
                        <i class="bi bi-x-circle text-danger me-2"></i>Hủy đơn hàng #SS-${order.id}
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form method="POST" action="${ctx}/orders/detail"
                      onsubmit="var r=this.querySelector('[name=cancelReason]').value.trim();if(!r){alert('Vui lòng nhập lý do hủy đơn.');return false;}">
                    <input type="hidden" name="orderId" value="${order.id}">
                    <input type="hidden" name="action" value="cancel">
                    <div class="modal-body pt-2">
                        <p style="font-size:14px;color:var(--text-muted);">Vui lòng cho chúng tôi biết lý do bạn muốn hủy đơn hàng này.</p>
                        <textarea class="form-control" name="cancelReason" style="border-radius:10px;font-size:14px;"
                                  rows="4" placeholder="Nhập lý do hủy..."></textarea>
                    </div>
                    <div class="modal-footer border-0 pt-0 gap-2">
                        <button type="button" class="btn btn-outline-secondary" style="border-radius:10px;" data-bs-dismiss="modal">Đóng</button>
                        <button type="submit" class="btn btn-danger" style="border-radius:10px;font-weight:600;">Xác nhận hủy</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    </c:if>
</c:forEach>
