<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- Success state -->
<div id="successState" style="text-align:center;padding:32px 0 8px;${reviewSuccess ? '' : 'display:none;'}">
    <div style="font-size:52px;margin-bottom:16px;">✅</div>
    <div style="font-size:18px;font-weight:700;color:var(--text);margin-bottom:8px;">
        Đánh giá của bạn đã được gửi thành công!
    </div>
    <div style="font-size:14px;color:var(--text-muted);margin-bottom:24px;">
        Cảm ơn bạn đã chia sẻ trải nghiệm về sản phẩm.
    </div>
    <a href="${ctx}/orders/detail?id=${orderId}"
       style="display:inline-flex;align-items:center;gap:8px;background:var(--primary);color:#fff;
              border-radius:12px;padding:12px 24px;font-size:14px;font-weight:600;text-decoration:none;">
        <i class="bi bi-arrow-left"></i>Quay lại đơn hàng
    </a>
</div>