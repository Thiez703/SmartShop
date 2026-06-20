<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!-- Modal hủy đơn -->
<div class="modal fade" id="cancelModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered" style="max-width:440px;">
        <div class="modal-content" style="border-radius:16px;border:none;">
            <div class="modal-header border-0 pb-0">
                <h5 class="modal-title fw-700"><i class="bi bi-x-circle text-danger me-2"></i>Hủy đơn hàng</h5>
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