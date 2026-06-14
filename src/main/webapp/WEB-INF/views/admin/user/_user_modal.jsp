<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!-- Modal chỉnh sửa người dùng -->
<div class="modal fade" id="editUserModal" tabindex="-1" aria-labelledby="editUserModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content" style="border-radius:16px;border:none;">
            <div class="modal-header" style="border-bottom:1px solid var(--border);padding:16px 20px;">
                <h5 class="modal-title" id="editUserModalLabel" style="font-size:16px;font-weight:700;">
                    <i class="bi bi-pencil-square me-2 text-primary"></i>Chỉnh sửa người dùng
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="POST" action="${pageContext.request.contextPath}/admin/users">
                <div class="modal-body" style="padding:20px;">
                    <input type="hidden" name="action" value="edit">
                    <input type="hidden" name="id" id="editUserId">
                    <div class="mb-3">
                        <label class="form-label" style="font-size:13px;font-weight:600;">Họ và tên <span class="text-danger">*</span></label>
                        <input type="text" name="fullname" id="editUserFullname" class="form-control" required
                               style="border-radius:10px;font-size:14px;">
                    </div>
                    <div class="mb-3">
                        <label class="form-label" style="font-size:13px;font-weight:600;">Email <span class="text-danger">*</span></label>
                        <input type="email" name="email" id="editUserEmail" class="form-control" required
                               style="border-radius:10px;font-size:14px;">
                    </div>
                    <div class="mb-3">
                        <label class="form-label" style="font-size:13px;font-weight:600;">Vai trò</label>
                        <select name="isAdmin" id="editUserRole" class="form-select" style="border-radius:10px;font-size:14px;">
                            <option value="false">Khách hàng</option>
                            <option value="true">Quản trị viên</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer" style="padding:12px 20px;border-top:1px solid var(--border);">
                    <button type="button" class="btn btn-outline-secondary btn-sm" data-bs-dismiss="modal"
                            style="border-radius:8px;font-size:13px;">Hủy</button>
                    <button type="submit" class="btn btn-primary btn-sm"
                            style="border-radius:8px;font-size:13px;">
                        <i class="bi bi-check-lg me-1"></i>Lưu thay đổi
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>