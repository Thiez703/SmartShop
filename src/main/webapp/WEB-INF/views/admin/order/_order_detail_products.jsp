<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<div class="detail-section">
    <div class="detail-section-title">
        <i class="bi bi-box-seam text-primary"></i>Sản phẩm đặt hàng
    </div>
    <div style="overflow-x:auto;">
        <table class="admin-table">
            <thead>
                <tr>
                    <th>Sản phẩm</th>
                    <th>Đơn giá</th>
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
                                        <img src="${ctx}${detail.product.images[0].imageUrl}"
                                             alt="${detail.productName}"
                                             onerror="this.src='${ctx}/assets/images/no-image.png'">
                                    </c:when>
                                    <c:otherwise>
                                        <img src="${ctx}/assets/images/no-image.png" alt="${detail.productName}">
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <span style="font-size:13px;font-weight:500;">${detail.productName}</span>
                        </div>
                    </td>
                    <td><fmt:formatNumber value="${detail.price}" pattern="#,###"/>₫</td>
                    <td>${detail.quantity}</td>
                    <td style="font-weight:700;color:var(--primary,#F37021);">
                        <fmt:formatNumber value="${detail.price * detail.quantity}" pattern="#,###"/>₫
                    </td>
                </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
    <div class="text-end mt-3" style="font-size:15px;font-weight:700;">
        Tổng cộng:
        <span style="color:var(--primary,#F37021);">
            <fmt:formatNumber value="${order.totalPrice}" pattern="#,###"/>₫
        </span>
    </div>
</div>