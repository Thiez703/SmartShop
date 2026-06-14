<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- ── Hidden product data for JS (desc + images list) ── --%>
<div id="product-data" class="d-none">
    <c:forEach var="p" items="${products}">
    <div id="pdata-${p.id}">
        <span class="p-desc"><c:out value="${p.description}"/></span>
        <c:forEach var="img" items="${p.images}">
        <span class="p-img"
              data-id="${img.id}"
              data-url="${img.imageUrl}"
              data-main="${img.main}"></span>
        </c:forEach>
    </div>
    </c:forEach>
</div>

<%-- ── ADD MODAL ── --%>
<div class="modal fade" id="addModal" tabindex="-1">
    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content">
            <form method="post"
                  action="${pageContext.request.contextPath}/admin/products"
                  enctype="multipart/form-data"
                  accept-charset="UTF-8">
                <input type="hidden" name="action" value="add">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">
                        <i class="bi bi-box-seam me-2 text-primary"></i>Thêm sản phẩm mới
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-2">
                        <label class="form-label-md mb-1">Hình ảnh sản phẩm
                            <small class="text-muted fw-normal">(tối đa 5 ảnh)</small>
                        </label>
                        <div class="img-strip" id="addPreview" style="display:flex; flex-direction:row; flex-wrap:wrap; gap:8px; align-items:flex-start;">
                            <label class="img-add-btn">
                                <i class="bi bi-plus-lg"></i>
                                <input type="file" name="images" multiple accept="image/*"
                                       onchange="previewImgs(this,'addPreview')">
                            </label>
                        </div>
                    </div>
                    <div class="row g-2">
                        <div class="col-md-8">
                            <label class="form-label-md">Tên sản phẩm <span class="text-danger">*</span></label>
                            <input type="text" name="name" id="addName" class="form-ctrl"
                                   placeholder="Nhập tên sản phẩm" required maxlength="255">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label-md">Danh mục <span class="text-danger">*</span></label>
                            <select name="categoryId" id="addCategory" class="form-ctrl" required>
                                <option value="">Chọn danh mục</option>
                                <c:forEach var="cat" items="${categories}">
                                    <option value="${cat.id}"><c:out value="${cat.name}"/></option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label-md">Giá bán (₫) <span class="text-danger">*</span></label>
                            <input type="number" name="price" class="form-ctrl"
                                   placeholder="0" min="1" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label-md">Tồn kho <span class="text-danger">*</span></label>
                            <input type="number" name="stockQuantity" class="form-ctrl"
                                   placeholder="0" min="0" required>
                        </div>
                        <div class="col-12">
                            <label class="form-label-md">Mô tả sản phẩm</label>
                            <textarea name="description" id="addDesc" class="form-ctrl" rows="4"
                                      placeholder="Nhập mô tả sản phẩm..."></textarea>
                        </div>
                        <div class="col-12">
                            <label class="form-label-md">Trạng thái</label>
                            <div class="form-switch-custom mt-1">
                                <input class="form-check-input" type="checkbox" name="active"
                                       id="addActive" checked
                                       style="width:40px;height:22px;cursor:pointer;">
                                <label for="addActive" style="font-size:14px;cursor:pointer;">Đang bán</label>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer gap-2">
                    <button type="button" class="btn btn-outline-secondary"
                            style="border-radius:9px;" data-bs-dismiss="modal">Hủy</button>
                    <button type="submit" class="btn-add" style="padding:9px 22px;">
                        <i class="bi bi-check-lg me-1"></i>Lưu sản phẩm
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<%-- ── EDIT MODAL ── --%>
<div class="modal fade" id="editModal" tabindex="-1">
    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content">
            <form method="post"
                  action="${pageContext.request.contextPath}/admin/products"
                  enctype="multipart/form-data"
                  accept-charset="UTF-8">
                <input type="hidden" name="action" value="edit">
                <input type="hidden" name="id" id="editId">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">
                        <i class="bi bi-pencil-square me-2 text-primary"></i>Sửa sản phẩm
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-2">
                        <label class="form-label-md mb-1">Hình ảnh sản phẩm
                            <small class="text-muted fw-normal">(click ảnh để đánh dấu xóa)</small>
                        </label>
                        <div class="img-strip" id="editStrip" style="display:flex; flex-direction:row; flex-wrap:wrap; gap:8px; align-items:flex-start;">
                            <label class="img-add-btn">
                                <i class="bi bi-plus-lg"></i>
                                <input type="file" name="images" multiple accept="image/*"
                                       onchange="previewImgs(this,'editStrip')">
                            </label>
                        </div>
                    </div>
                    <div class="row g-3">
                        <div class="col-md-8">
                            <label class="form-label-md">Tên sản phẩm <span class="text-danger">*</span></label>
                            <input type="text" name="name" id="editName" class="form-ctrl"
                                   required maxlength="255">
                        </div>
                        <div class="col-md-4">
                            <label class="form-label-md">Danh mục <span class="text-danger">*</span></label>
                            <select name="categoryId" id="editCategory" class="form-ctrl" required>
                                <option value="">Chọn danh mục</option>
                                <c:forEach var="cat" items="${categories}">
                                    <option value="${cat.id}"><c:out value="${cat.name}"/></option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label-md">Giá bán (₫) <span class="text-danger">*</span></label>
                            <input type="number" name="price" id="editPrice" class="form-ctrl"
                                   min="1" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label-md">Tồn kho <span class="text-danger">*</span></label>
                            <input type="number" name="stockQuantity" id="editStock"
                                   class="form-ctrl" min="0" required>
                        </div>
                        <div class="col-12">
                            <label class="form-label-md">Mô tả sản phẩm</label>
                            <textarea name="description" id="editDesc" class="form-ctrl" rows="4"></textarea>
                        </div>
                        <div class="col-12">
                            <label class="form-label-md">Trạng thái</label>
                            <div class="form-switch-custom mt-1">
                                <input class="form-check-input" type="checkbox" name="active"
                                       id="editActive"
                                       style="width:40px;height:22px;cursor:pointer;">
                                <label for="editActive" style="font-size:14px;cursor:pointer;">Đang bán</label>
                            </div>
                        </div>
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