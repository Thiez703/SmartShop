<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- ── ADD MODAL ── --%>
<div class="modal fade" id="addModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form method="post"
                  action="${pageContext.request.contextPath}/admin/categories"
                  accept-charset="UTF-8">
                <input type="hidden" name="action" value="add">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">
                        <i class="bi bi-plus-circle me-2 text-primary"></i>Thêm danh mục mới
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label-md">Tên danh mục <span class="text-danger">*</span></label>
                        <input type="text" name="name" class="form-ctrl"
                               placeholder="Nhập tên danh mục" required maxlength="100">
                    </div>
                    <div class="mb-1">
                        <label class="form-label-md">Mô tả</label>
                        <textarea name="description" class="form-ctrl" rows="3"
                                  placeholder="Nhập mô tả (tuỳ chọn)"></textarea>
                    </div>
                </div>
                <div class="modal-footer gap-2">
                    <button type="button" class="btn btn-outline-secondary"
                            style="border-radius:9px;" data-bs-dismiss="modal">Hủy</button>
                    <button type="submit" class="btn-add" style="padding:9px 22px;">
                        <i class="bi bi-check-lg me-1"></i>Lưu
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<%-- ── EDIT MODAL ── --%>
<div class="modal fade" id="editModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form method="post"
                  action="${pageContext.request.contextPath}/admin/categories"
                  accept-charset="UTF-8">
                <input type="hidden" name="action" value="edit">
                <input type="hidden" name="id" id="editId">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">
                        <i class="bi bi-pencil-square me-2 text-primary"></i>Sửa danh mục
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label-md">Tên danh mục <span class="text-danger">*</span></label>
                        <input type="text" name="name" id="editName" class="form-ctrl"
                               required maxlength="100">
                    </div>
                    <div class="mb-1">
                        <label class="form-label-md">Mô tả</label>
                        <textarea name="description" id="editDesc" class="form-ctrl" rows="3"></textarea>
                    </div>
                </div>
                <div class="modal-footer gap-2">
                    <button type="button" class="btn btn-outline-secondary"
                            style="border-radius:9px;" data-bs-dismiss="modal">Hủy</button>
                    <button type="submit" class="btn-add" style="padding:9px 22px;">
                        <i class="bi bi-check-lg me-1"></i>Cập nhật
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>