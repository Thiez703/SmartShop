<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<div class="text-center py-5">
    <i class="bi bi-receipt" style="font-size:56px;color:var(--text-muted);"></i>
    <p class="mt-3 mb-1" style="font-size:16px;font-weight:600;">Bạn chưa có đơn hàng nào</p>
    <p style="font-size:13px;color:var(--text-muted);">Hãy mua sắm và đặt hàng để xem lịch sử đơn hàng tại đây.</p>
    <a href="${ctx}/products" class="btn btn-primary mt-2"
       style="border-radius:20px;padding:8px 24px;font-size:14px;font-weight:600;">
        <i class="bi bi-bag me-1"></i> Mua sắm ngay
    </a>
</div>