<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<!-- Products -->
<div class="detail-card">
    <div class="detail-card-title"><i class="bi bi-box-seam"></i>Sản phẩm đặt hàng</div>
    <div style="overflow-x:auto;">
        <table class="products-table">
            <thead>
                <tr>
                    <th>Sản phẩm</th>
                    <th>Giá</th>
                    <th>SL</th>
                    <th>Thành tiền</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="detail" items="${order.orderDetails}">
                <tr>
                    <td>
                        <div class="prod-cell">
                            <div class="prod-thumb">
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
                            <div class="prod-name">${detail.productName}</div>
                            <c:if test="${order.status == 'DELIVERED'}">
                                <c:choose>
                                    <c:when test="${reviewedProductIds.contains(detail.product.id)}">
                                        <span style="font-size:11px;color:#2E7D32;font-weight:600;">
                                            <i class="bi bi-check-circle-fill me-1"></i>Đã đánh giá
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="${ctx}/review?orderId=${order.id}&productId=${detail.product.id}"
                                           style="font-size:11px;color:var(--primary);font-weight:600;text-decoration:none;display:inline-flex;align-items:center;gap:3px;margin-top:4px;">
                                            <i class="bi bi-star"></i>Đánh giá
                                        </a>
                                    </c:otherwise>
                                </c:choose>
                            </c:if>
                        </div>
                    </td>
                    <td><fmt:formatNumber value="${detail.price}" type="number" groupingUsed="true"/>₫</td>
                    <td>${detail.quantity}</td>
                    <td class="text-primary-custom">
                        <fmt:formatNumber value="${detail.price * detail.quantity}"
                                          type="number" groupingUsed="true"/>₫
                    </td>
                </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>