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
    <button class="admin-sidebar-toggle" onclick="document.getElementById('adminSidebar').classList.toggle('open')" style="display:none;position:fixed;top:14px;left:14px;z-index:1100;background:#1a1a2e;color:#fff;border:none;border-radius:8px;width:38px;height:38px;align-items:center;justify-content:center;font-size:18px;cursor:pointer;">
        <i class="bi bi-list"></i>
    </button>
    <jsp:include page="/WEB-INF/views/admin/layout/admin-sidebar.jsp"/>

    <div class="admin-main">
        <div class="admin-topbar">
            <div class="topbar-title"><i class="bi bi-box-seam me-2 text-primary"></i>Quản lý sản phẩm</div>
            <button class="btn-add" data-bs-toggle="modal" data-bs-target="#productModal">
                <i class="bi bi-plus-lg me-1"></i>Thêm sản phẩm
            </button>
        </div>

        <div class="admin-content">
            <!-- Filter bar -->
            <div class="filter-bar">
                <div class="search-wrap">
                    <i class="bi bi-search"></i>
                    <input type="text" class="filter-input" placeholder="Tìm kiếm sản phẩm...">
                </div>
                <select class="filter-select">
                    <option>Tất cả danh mục</option>
                    <option>Điện thoại</option>
                    <option>Laptop</option>
                    <option>Âm thanh</option>
                    <option>Thời trang</option>
                </select>
                <select class="filter-select">
                    <option>Tất cả trạng thái</option>
                    <option>Đang bán</option>
                    <option>Ngừng bán</option>
                </select>
            </div>

            <!-- Table -->
            <div class="card-box">
                <div style="overflow-x:auto;">
                    <table class="admin-table">
                        <thead><tr><th>#</th><th>Ảnh</th><th>Tên sản phẩm</th><th>Danh mục</th><th>Giá</th><th>Tồn kho</th><th>Trạng thái</th><th>Hành động</th></tr></thead>
                        <tbody>
                            <c:forEach begin="1" end="10" var="i">
                            <tr>
                                <td style="color:var(--text-muted);">${i}</td>
                                <td><div class="prod-img-sm"><img src="https://placehold.co/40x40/F5F7FA/F37021?text=${i}" alt="SP${i}"></div></td>
                                <td><div class="prod-name-sm">Sản phẩm mẫu số ${i} — Chất lượng cao</div></td>
                                <td>Điện thoại</td>
                                <td><span style="font-weight:600;color:var(--primary);">${i * 199000}₫</span></td>
                                <td>${i * 12 + 5}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${i % 4 == 0}"><span class="badge-inactive">Ngừng bán</span></c:when>
                                        <c:otherwise><span class="badge-active">Đang bán</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <button class="btn-icon-edit" data-bs-toggle="modal" data-bs-target="#productModal" title="Sửa"><i class="bi bi-pencil-square"></i></button>
                                    <button class="btn-icon-del" title="Xóa"><i class="bi bi-trash3"></i></button>
                                </td>
                            </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
                <div class="admin-paging">
                    <button class="page-btn-sm">|&lt;</button>
                    <button class="page-btn-sm">&lt;</button>
                    <button class="page-btn-sm active">1</button>
                    <button class="page-btn-sm">2</button>
                    <button class="page-btn-sm">3</button>
                    <span style="font-size:13px;color:var(--text-muted);padding:0 4px;">…</span>
                    <button class="page-btn-sm">89</button>
                    <button class="page-btn-sm">&gt;</button>
                    <button class="page-btn-sm">&gt;|</button>
                    <span style="font-size:12px;color:var(--text-muted);margin-left:8px;">Tổng 892 sản phẩm</span>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Product Modal -->
<div class="modal fade" id="productModal" tabindex="-1">
    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title fw-700"><i class="bi bi-box-seam me-2 text-primary"></i>Thêm / Sửa sản phẩm</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <!-- Image upload -->
                <div class="mb-3">
                    <label class="form-label-md mb-2">Hình ảnh sản phẩm</label>
                    <label class="upload-zone d-block">
                        <i class="bi bi-cloud-upload" style="font-size:32px;color:var(--text-muted);"></i>
                        <div style="font-size:14px;font-weight:500;margin-top:6px;color:var(--text-muted);">
                            <i class="bi bi-cloud-upload me-1"></i>Click để tải ảnh lên (tối đa 5 ảnh)
                        </div>
                        <div style="font-size:12px;color:var(--text-muted);margin-top:3px;">JPG, PNG — tối đa 5MB mỗi ảnh</div>
                        <input type="file" multiple accept="image/*" onchange="previewProdImgs(this)">
                    </label>
                    <div class="img-preview-wrap" id="prodImgPreview"></div>
                </div>
                <div class="row g-3">
                    <div class="col-md-8">
                        <label class="form-label-md">Tên sản phẩm <span class="text-danger">*</span></label>
                        <input type="text" class="form-ctrl" placeholder="Nhập tên sản phẩm">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label-md">Danh mục <span class="text-danger">*</span></label>
                        <select class="form-ctrl">
                            <option>Chọn danh mục</option>
                            <option>Điện thoại</option>
                            <option>Laptop</option>
                            <option>Âm thanh</option>
                            <option>Thời trang</option>
                            <option>Nhà cửa</option>
                        </select>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label-md">Giá bán (₫) <span class="text-danger">*</span></label>
                        <input type="number" class="form-ctrl" placeholder="0">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label-md">Giá gốc (₫)</label>
                        <input type="number" class="form-ctrl" placeholder="0">
                    </div>
                    <div class="col-md-4">
                        <label class="form-label-md">Tồn kho <span class="text-danger">*</span></label>
                        <input type="number" class="form-ctrl" placeholder="0">
                    </div>
                    <div class="col-12">
                        <div class="d-flex align-items-center justify-content-between mb-1">
                            <label class="form-label-md mb-0">Mô tả sản phẩm</label>
                            <button type="button" class="btn-ai" onclick="simulateAI()">
                                <i class="bi bi-robot me-1"></i>
                                <i class="bi bi-hourglass-split ai-spinner" id="aiSpinner"></i>
                                Sinh mô tả bằng AI
                            </button>
                        </div>
                        <textarea class="form-ctrl" id="descTextarea" rows="5" placeholder="Nhập mô tả sản phẩm hoặc dùng AI để sinh tự động..."></textarea>
                    </div>
                    <div class="col-12">
                        <label class="form-label-md">Trạng thái</label>
                        <div class="form-switch-custom mt-1">
                            <input class="form-check-input" type="checkbox" id="activeSwitch" checked style="width:40px;height:22px;cursor:pointer;">
                            <label for="activeSwitch" style="font-size:14px;cursor:pointer;">Đang bán</label>
                        </div>
                    </div>
                </div>
            </div>
            <div class="modal-footer gap-2">
                <button type="button" class="btn btn-outline-secondary" style="border-radius:9px;" data-bs-dismiss="modal">Hủy</button>
                <button type="button" class="btn-add" style="padding:9px 22px;">
                    <i class="bi bi-check-lg me-1"></i>Lưu sản phẩm
                </button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/admin/product-management.js"></script>
</body>
</html>
