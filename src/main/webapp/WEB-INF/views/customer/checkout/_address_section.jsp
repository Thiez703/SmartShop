<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- Địa chỉ giao hàng -->
<div class="checkout-section">
    <div class="checkout-section-title">
        <i class="bi bi-geo-alt-fill text-primary"></i> Địa chỉ giao hàng
    </div>

    <c:choose>
        <c:when test="${not empty addresses}">
            <c:forEach var="addr" items="${addresses}">
                <label class="addr-option ${addr['default'] ? 'selected' : ''}">
                    <input type="radio" name="addressId" value="${addr.id}"
                        ${addr['default'] ? 'checked' : ''}>
                    <div class="addr-option-content">
                        <div class="addr-name">
                            ${addr.fullname}
                            <c:if test="${addr['default']}">
                                <span class="badge-default">Mặc định</span>
                            </c:if>
                        </div>
                        <div class="addr-detail"><i class="bi bi-telephone me-1"></i>${addr.phone}</div>
                        <div class="addr-detail">
                            <i class="bi bi-geo-alt me-1"></i>
                            ${addr.detail}, ${addr.district}, ${addr.province}
                        </div>
                    </div>
                </label>
            </c:forEach>
        </c:when>
        <c:otherwise>
            <p style="font-size:13px;color:var(--text-muted);">
                Bạn chưa có địa chỉ giao hàng. Vui lòng thêm địa chỉ bên dưới.
            </p>
        </c:otherwise>
    </c:choose>

    <a href="${ctx}/profile?tab=address&showForm=true" class="add-addr-toggle" style="text-decoration: none; display: inline-block;">
        <i class="bi bi-plus-circle me-1"></i> Thêm địa chỉ mới
    </a>
</div>