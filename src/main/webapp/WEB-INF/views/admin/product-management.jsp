<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="activePage" value="products" scope="request"/>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Quản lý sản phẩm — SmartShop Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-sidebar.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/product-management.css">
</head>
<body>
<div class="admin-layout">
    <button class="admin-sidebar-toggle"
            onclick="document.getElementById('adminSidebar').classList.toggle('open')"
            style="display:none;position:fixed;top:14px;left:14px;z-index:1100;background:#1a1a2e;color:#fff;border:none;border-radius:8px;width:38px;height:38px;align-items:center;justify-content:center;font-size:18px;cursor:pointer;">
        <i class="bi bi-list"></i>
    </button>
    <jsp:include page="/WEB-INF/views/admin/layout/admin-sidebar.jsp"/>

    <div class="admin-main">
        <c:set var="topbarTitle" value="Quản lý sản phẩm" scope="request"/>
        <c:set var="topbarIcon"  value="bi bi-box-seam" scope="request"/>
        <c:set var="topbarExtra" scope="request">
            <button class="btn-add" data-bs-toggle="modal" data-bs-target="#addModal">
                <i class="bi bi-plus-lg me-1"></i>Thêm sản phẩm
            </button>
        </c:set>
        <jsp:include page="/WEB-INF/views/admin/layout/admin-topbar.jsp"/>

        <div class="admin-content">

            <%-- ── Alerts ── --%>
            <c:if test="${not empty param.success}">
            <div class="alert alert-success alert-dismissible fade show mb-3" role="alert">
                <i class="bi bi-check-circle-fill me-2"></i>
                <c:choose>
                    <c:when test="${param.success eq 'add'}">Thêm sản phẩm thành công!</c:when>
                    <c:when test="${param.success eq 'edit'}">Cập nhật sản phẩm thành công!</c:when>
                    <c:when test="${param.success eq 'delete'}">Xóa / ngừng bán sản phẩm thành công!</c:when>
                    <c:otherwise>Thao tác thành công!</c:otherwise>
                </c:choose>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            </c:if>
            <c:if test="${not empty param.error}">
            <div class="alert alert-danger alert-dismissible fade show mb-3" role="alert">
                <i class="bi bi-exclamation-circle-fill me-2"></i>
                <c:choose>
                    <c:when test="${param.error eq 'invalid_input'}">Dữ liệu không hợp lệ. Vui lòng kiểm tra lại.</c:when>
                    <c:when test="${param.error eq 'not_found'}">Sản phẩm không tồn tại.</c:when>
                    <c:otherwise>Đã xảy ra lỗi. Vui lòng thử lại.</c:otherwise>
                </c:choose>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
            </c:if>

            <%-- ── Filter bar ── --%>
            <form method="get" action="${pageContext.request.contextPath}/admin/products"
                  class="filter-bar">
                <div class="search-wrap">
                    <i class="bi bi-search"></i>
                    <input type="text" name="keyword" class="filter-input"
                           placeholder="Tìm kiếm sản phẩm..." value="${keyword}">
                </div>
                <select name="categoryId" class="filter-select" onchange="this.form.submit()">
                    <option value="">Tất cả danh mục</option>
                    <c:forEach var="cat" items="${categories}">
                        <option value="${cat.id}" ${categoryId == cat.id ? 'selected' : ''}>
                            <c:out value="${cat.name}"/>
                        </option>
                    </c:forEach>
                </select>
                <select name="status" class="filter-select" onchange="this.form.submit()">
                    <option value="" ${empty status ? 'selected' : ''}>Tất cả trạng thái</option>
                    <option value="active"   ${'active'   eq status ? 'selected' : ''}>Đang bán</option>
                    <option value="inactive" ${'inactive' eq status ? 'selected' : ''}>Ngừng bán</option>
                </select>
                <button type="submit" class="btn-add" style="padding:8px 16px;font-size:13px;">
                    <i class="bi bi-search me-1"></i>Tìm
                </button>
            </form>

            <%-- ── Table ── --%>
            <div class="card-box">
                <div style="overflow-x:auto;">
                    <table class="admin-table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Ảnh</th>
                                <th>Tên sản phẩm</th>
                                <th>Danh mục</th>
                                <th>Giá</th>
                                <th>Tồn kho</th>
                                <th>Trạng thái</th>
                                <th>Hành động</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="p" items="${products}" varStatus="st">
                            <tr>
                                <td style="color:var(--text-muted);">
                                    ${(currentPage - 1) * 10 + st.count}
                                </td>
                                <td>
                                    <div class="prod-img-sm">
                                        <c:choose>
                                            <c:when test="${not empty p.images}">
                                                <img src="${pageContext.request.contextPath}${p.images[0].imageUrl}"
                                                     alt="${p.name}">
                                            </c:when>
                                            <c:otherwise>
                                                <img src="https://placehold.co/40x40/F5F7FA/999?text=SP"
                                                     alt="no-img">
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </td>
                                <td>
                                    <div class="prod-name-sm"><c:out value="${p.name}"/></div>
                                </td>
                                <td>${p.category.name}</td>
                                <td>
                                    <span style="font-weight:600;color:var(--primary);">
                                        <fmt:formatNumber value="${p.price}" type="number" groupingUsed="true"/>₫
                                    </span>
                                </td>
                                <td>${p.stockQuantity}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${p.active}">
                                            <span class="badge-active">Đang bán</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge-inactive">Ngừng bán</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td style="white-space:nowrap;">
                                    <button class="btn-icon-edit"
                                            data-bs-toggle="modal"
                                            data-bs-target="#editModal"
                                            data-id="${p.id}"
                                            data-name="${p.name}"
                                            data-price="${p.price}"
                                            data-stock="${p.stockQuantity}"
                                            data-category="${p.category.id}"
                                            data-active="${p.active}"
                                            onclick="fillEditProduct(this, ${p.id})"
                                            title="Sửa">
                                        <i class="bi bi-pencil-square"></i>
                                    </button>
                                    <form method="post"
                                          action="${pageContext.request.contextPath}/admin/products"
                                          accept-charset="UTF-8"
                                          style="display:inline;"
                                          onsubmit="return confirm('Xóa / ngừng bán sản phẩm này?')">
                                        <input type="hidden" name="action" value="delete">
                                        <input type="hidden" name="id" value="${p.id}">
                                        <button type="submit" class="btn-icon-del" title="Xóa">
                                            <i class="bi bi-trash3"></i>
                                        </button>
                                    </form>
                                </td>
                            </tr>
                            </c:forEach>
                            <c:if test="${empty products}">
                            <tr>
                                <td colspan="8" class="text-center py-5" style="color:var(--text-muted);">
                                    <i class="bi bi-inbox" style="font-size:36px;"></i>
                                    <div class="mt-2">Không có sản phẩm nào.</div>
                                </td>
                            </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>

                <%-- ── Pagination ── --%>
                <c:if test="${totalPages > 1}">
                <%-- Xây filter query string: luôn bắt đầu rỗng, thêm & trước mỗi param --%>
                <c:set var="filterQs" value=""/>
                <c:if test="${not empty keyword}"><c:set var="filterQs" value="${filterQs}&keyword=${keyword}"/></c:if>
                <c:if test="${not empty categoryId}"><c:set var="filterQs" value="${filterQs}&categoryId=${categoryId}"/></c:if>
                <c:if test="${not empty status}"><c:set var="filterQs" value="${filterQs}&status=${status}"/></c:if>
                <c:set var="pageBase" value="${pageContext.request.contextPath}/admin/products"/>
                <div class="admin-paging">
                    <a href="${pageBase}?page=1${filterQs}"
                       class="page-btn-sm ${currentPage == 1 ? 'disabled' : ''}">|&lt;</a>
                    <a href="${pageBase}?page=${currentPage > 1 ? currentPage - 1 : 1}${filterQs}"
                       class="page-btn-sm ${currentPage == 1 ? 'disabled' : ''}">&lt;</a>

                    <c:forEach begin="1" end="${totalPages}" var="pg">
                        <c:if test="${pg >= currentPage - 2 && pg <= currentPage + 2}">
                            <a href="${pageBase}?page=${pg}${filterQs}"
                               class="page-btn-sm ${pg == currentPage ? 'active' : ''}">${pg}</a>
                        </c:if>
                    </c:forEach>

                    <a href="${pageBase}?page=${currentPage < totalPages ? currentPage + 1 : totalPages}${filterQs}"
                       class="page-btn-sm ${currentPage == totalPages ? 'disabled' : ''}">&gt;</a>
                    <a href="${pageBase}?page=${totalPages}${filterQs}"
                       class="page-btn-sm ${currentPage == totalPages ? 'disabled' : ''}">&gt;|</a>

                    <span style="font-size:12px;color:var(--text-muted);margin-left:8px;">
                        Trang ${currentPage}/${totalPages}
                    </span>
                </div>
                </c:if>
            </div>
        </div>
    </div>
</div>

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
                    <%-- Ảnh sản phẩm (hiện tại + thêm mới cùng hàng) --%>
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

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
var CTX = '${pageContext.request.contextPath}';

function fillEditProduct(btn, productId) {
    document.getElementById('editId').value    = btn.dataset.id;
    document.getElementById('editName').value  = btn.dataset.name;
    document.getElementById('editPrice').value = btn.dataset.price;
    document.getElementById('editStock').value = btn.dataset.stock;
    document.getElementById('editActive').checked = (btn.dataset.active === 'true');

    // Category select
    var catSel = document.getElementById('editCategory');
    for (var i = 0; i < catSel.options.length; i++) {
        catSel.options[i].selected = (catSel.options[i].value === btn.dataset.category);
    }

    // Description
    var pdata = document.getElementById('pdata-' + productId);
    if (pdata) {
        document.getElementById('editDesc').value =
            pdata.querySelector('.p-desc').textContent.trim();
    }

    // Ảnh sản phẩm: reset strip rồi nạp ảnh hiện tại
    var editStrip = document.getElementById('editStrip');
    editStrip.querySelectorAll('.img-preview-item').forEach(function(el) { el.remove(); });
    editStrip._dt          = new DataTransfer();
    editStrip._uploadInput = null;
    var addBtnEdit = editStrip.querySelector('.img-add-btn');
    if (pdata) {
        pdata.querySelectorAll('.p-img').forEach(function(imgEl) {
            var id  = imgEl.dataset.id;
            var url = CTX + imgEl.dataset.url;
            var div = document.createElement('div');
            div.className = 'img-preview-item';
            div.innerHTML =
                '<img src="' + url + '" alt="">' +
                '<label style="position:absolute;top:-6px;right:-6px;cursor:pointer;" title="Đánh dấu xóa">' +
                '  <input type="checkbox" name="deleteImages[]" value="' + id + '" class="d-none" onchange="toggleDelImg(this)">' +
                '  <span class="img-remove"><i class="bi bi-x"></i></span>' +
                '</label>';
            editStrip.insertBefore(div, addBtnEdit);
        });
    }
    updateAddBtn(editStrip);
}

function toggleDelImg(cb) {
    var item = cb.closest('.img-preview-item');
    if (cb.checked) {
        item.style.opacity = '0.35';
        item.querySelector('img').style.filter = 'grayscale(1)';
    } else {
        item.style.opacity = '1';
        item.querySelector('img').style.filter = '';
    }
}

// ── Upload preview (cộng dồn qua nhiều lần click) ──────────────────
function previewImgs(input, containerId) {
    var strip = document.getElementById(containerId);
    var MAX   = 5;

    if (!strip._dt) strip._dt = new DataTransfer();

    // Cộng dồn file mới vào DataTransfer, bỏ qua trùng lặp
    var skipped = 0;
    Array.from(input.files).forEach(function(f) {
        var dup = Array.from(strip._dt.files).some(function(e) {
            return e.name === f.name && e.size === f.size;
        });
        if (dup) return;
        if (strip._dt.files.length < MAX) {
            strip._dt.items.add(f);
        } else {
            skipped++;
        }
    });
    if (skipped > 0) alert('Tối đa ' + MAX + ' ảnh');

    // Ghi lại vào input để form submit đúng
    input.files        = strip._dt.files;
    strip._uploadInput = input;

    // Xóa thumbnail ảnh mới cũ (nhận ra qua data-file-name),
    // giữ nguyên ảnh hiện có của edit modal và .img-add-btn
    strip.querySelectorAll('.img-preview-item[data-file-name]').forEach(function(el) {
        el.remove();
    });

    // Tìm nút thêm — luôn đặt thumbnail TRƯỚC nút này
    var addBtn = strip.querySelector('.img-add-btn');

    // Render từng thumbnail trực tiếp trong .img-strip
    Array.from(strip._dt.files).forEach(function(file) {
        var div              = document.createElement('div');
        div.className        = 'img-preview-item';
        div.dataset.fileName = file.name;
        div.dataset.fileSize = String(file.size);
        div.innerHTML =
            '<img src="" alt="preview">' +
            '<button type="button" class="img-remove"' +
            ' onclick="removeImgItem(this,\'' + containerId + '\')">' +
            '<i class="bi bi-x"></i></button>';

        // Chèn trực tiếp vào .img-strip, trước .img-add-btn
        strip.insertBefore(div, addBtn);

        // Điền src ảnh bất đồng bộ (giữ đúng thứ tự)
        var reader = new FileReader();
        reader.onload = function(e) { div.querySelector('img').src = e.target.result; };
        reader.readAsDataURL(file);
    });

    updateAddBtn(strip);
}

function removeImgItem(btn, containerId) {
    var strip  = document.getElementById(containerId);
    var item   = btn.closest('.img-preview-item');
    var rmName = item.dataset.fileName;
    var rmSize = item.dataset.fileSize;

    if (strip._dt) {
        var newDt = new DataTransfer();
        Array.from(strip._dt.files).forEach(function(f) {
            if (!(f.name === rmName && String(f.size) === rmSize)) newDt.items.add(f);
        });
        strip._dt = newDt;
        if (strip._uploadInput) strip._uploadInput.files = newDt.files;
    }
    item.remove();
    updateAddBtn(strip);
}

function updateAddBtn(strip) {
    var btn = strip.querySelector('.img-add-btn');
    if (!btn) return;
    btn.style.display = strip.querySelectorAll('.img-preview-item').length >= 5 ? 'none' : '';
}

// Reset khi mở lại Add Modal
document.getElementById('addModal').addEventListener('show.bs.modal', function() {
    var strip = document.getElementById('addPreview');
    // Xóa tất cả thumbnail (add modal không có ảnh hiện có)
    strip.querySelectorAll('.img-preview-item').forEach(function(el) { el.remove(); });
    strip._dt          = new DataTransfer();
    strip._uploadInput = null;
    var btn = strip.querySelector('.img-add-btn');
    if (btn) btn.style.display = '';
});
</script>
</body>
</html>
