<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="activePage" value="products" scope="request"/>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Sửa sản phẩm — SmartShop Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-sidebar.css?v=2">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-global.css?v=2">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/product-management.css?v=2">
<style>
    .old-img-container {
        display: inline-block;
        position: relative;
        margin-right: 10px;
        margin-bottom: 10px;
        border: 1px solid #ddd;
        border-radius: 8px;
        padding: 4px;
    }
    .old-img-container img {
        width: 80px;
        height: 80px;
        object-fit: cover;
        border-radius: 4px;
    }
    .img-del-cb {
        position: absolute;
        top: 5px;
        right: 5px;
        transform: scale(1.2);
    }
</style>
</head>
<body>
<div class="admin-layout">
    <jsp:include page="/WEB-INF/views/admin/layout/admin-sidebar.jsp"/>

    <div class="admin-main">
        <c:set var="topbarTitle" value="Sửa sản phẩm" scope="request"/>
        <c:set var="topbarIcon"  value="bi bi-pencil-square" scope="request"/>
        <c:set var="topbarExtra" scope="request">
            <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-outline-secondary" style="border-radius:9px; padding:8px 16px;">
                <i class="bi bi-arrow-left me-1"></i>Quay lại
            </a>
        </c:set>
        <jsp:include page="/WEB-INF/views/admin/layout/admin-topbar.jsp"/>

        <div class="admin-content">
            <div class="card" style="border: none; box-shadow: 0 4px 12px rgba(0,0,0,0.04); border-radius: var(--radius-md); max-width: 800px; margin: 0 auto;">
                <div class="card-body p-4">
                    <form method="post" action="${pageContext.request.contextPath}/admin/products" enctype="multipart/form-data" accept-charset="UTF-8">
                        <input type="hidden" name="action" value="edit">
                        <input type="hidden" name="id" value="${productEdit.id}">
                        
                        <div class="mb-4">
                            <label class="form-label-md mb-2">Ảnh hiện tại <small class="text-muted fw-normal">(Đánh dấu chọn để xóa)</small></label>
                            <div>
                                <c:forEach var="img" items="${productEdit.images}">
                                    <div class="old-img-container">
                                        <img src="${pageContext.request.contextPath}${img.imageUrl}" alt="img">
                                        <input type="checkbox" name="deleteImages[]" value="${img.id}" class="form-check-input img-del-cb" title="Xóa ảnh này">
                                    </div>
                                </c:forEach>
                                <c:if test="${empty productEdit.images}">
                                    <span class="text-muted" style="font-size:14px;">Chưa có ảnh nào.</span>
                                </c:if>
                            </div>
                        </div>

                        <div class="mb-4">
                            <label class="form-label-md mb-2">Thêm ảnh mới <small class="text-muted fw-normal">(chọn file)</small></label>
                            <input type="file" name="images" class="form-control" multiple accept="image/*">
                        </div>
                        
                        <div class="row g-4">
                            <div class="col-md-8">
                                <label class="form-label-md">Tên sản phẩm <span class="text-danger">*</span></label>
                                <input type="text" name="name" class="form-ctrl" value="${productEdit.name}" required maxlength="255">
                            </div>
                            <div class="col-md-4">
                                <label class="form-label-md">Danh mục <span class="text-danger">*</span></label>
                                <select name="categoryId" class="form-ctrl" required>
                                    <option value="">Chọn danh mục</option>
                                    <c:forEach var="cat" items="${categories}">
                                        <option value="${cat.id}" ${cat.id == productEdit.category.id ? 'selected' : ''}><c:out value="${cat.name}"/></option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label-md">Giá bán (₫) <span class="text-danger">*</span></label>
                                <input type="number" name="price" class="form-ctrl" value="${productEdit.price}" min="1" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label-md">Tồn kho <span class="text-danger">*</span></label>
                                <input type="number" name="stockQuantity" class="form-ctrl" value="${productEdit.stockQuantity}" min="0" required>
                            </div>
                            <div class="col-12">
                                <label class="form-label-md">Mô tả sản phẩm</label>
                                <textarea name="description" class="form-ctrl" rows="5">${productEdit.description}</textarea>
                            </div>
                            <div class="col-12">
                                <label class="form-label-md">Trạng thái</label>
                                <div class="form-switch-custom mt-2">
                                    <input class="form-check-input" type="checkbox" name="active" id="editActive" ${productEdit.active ? 'checked' : ''} style="width:40px;height:22px;cursor:pointer;">
                                    <label for="editActive" style="font-size:14px;cursor:pointer;">Đang bán</label>
                                </div>
                            </div>
                        </div>
                        
                        <div class="d-flex justify-content-end gap-2 mt-4 pt-3" style="border-top: 1px solid rgba(0,0,0,0.06);">
                            <a href="${pageContext.request.contextPath}/admin/products" class="btn btn-outline-secondary" style="border-radius:9px; padding:10px 24px;">Hủy</a>
                            <button type="submit" class="btn-add" style="padding:10px 24px;">
                                <i class="bi bi-check-lg me-1"></i>Cập nhật
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
