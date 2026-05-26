<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="activePage" value="ai" scope="request"/>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AI Tools — SmartShop Admin</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/admin-sidebar.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/admin/ai-tools.css">
</head>
<body>
<div class="admin-layout">
    <jsp:include page="/WEB-INF/views/admin/layout/admin-sidebar.jsp"/>
    <div class="admin-main">
        <div class="admin-topbar">
            <div class="topbar-title"><i class="bi bi-robot me-2 text-primary"></i>AI Tools</div>
        </div>
        <div class="admin-content">

            <!-- Card 1: Sinh mô tả -->
            <div class="ai-card">
                <div class="ai-card-header">
                    <div class="ai-card-title">
                        <i class="bi bi-robot"></i>
                        Sinh mô tả sản phẩm tự động
                    </div>
                    <span class="ai-badge"><i class="bi bi-magic me-1"></i>Powered by Gemini</span>
                </div>
                <div class="ai-card-body">
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label-md">Tên sản phẩm <span class="text-danger">*</span></label>
                            <input type="text" class="form-ctrl" id="productName" placeholder="vd: iPhone 15 Pro Max 256GB">
                        </div>
                        <div class="col-md-6">
                            <label class="form-label-md">Danh mục</label>
                            <select class="form-ctrl" id="productCat">
                                <option>Chọn danh mục</option>
                                <option>Điện thoại</option>
                                <option>Laptop</option>
                                <option>Âm thanh</option>
                                <option>Thời trang</option>
                            </select>
                        </div>
                        <div class="col-12">
                            <label class="form-label-md">Từ khoá / Tính năng chính</label>
                            <div class="tags-input" id="tagsWrap" onclick="document.getElementById('tagInput').focus()">
                                <span class="tag-item">Camera 200MP <button type="button" onclick="removeTag(this)"><i class="bi bi-x"></i></button></span>
                                <span class="tag-item">Pin 5000mAh <button type="button" onclick="removeTag(this)"><i class="bi bi-x"></i></button></span>
                                <input type="text" id="tagInput" placeholder="Nhập từ khoá, Enter để thêm">
                            </div>
                        </div>
                        <div class="col-12">
                            <button class="btn-generate" id="btnGenerate" onclick="generateDesc()">
                                <i class="bi bi-magic me-1"></i>
                                <i class="bi bi-hourglass-split spin" id="genSpinner" style="display:none;"></i>
                                Sinh mô tả bằng AI
                            </button>
                        </div>
                        <div class="col-12">
                            <label class="form-label-md">Kết quả mô tả</label>
                            <div class="result-box">
                                <textarea class="form-ctrl" id="aiResult" rows="7"
                                    placeholder="Mô tả AI sẽ xuất hiện ở đây sau khi bạn nhấn 'Sinh mô tả bằng AI'..."
                                    style="padding-right:80px;"></textarea>
                                <button class="btn-copy" onclick="copyResult()" title="Sao chép">
                                    <i class="bi bi-clipboard"></i> Sao chép
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Card 2: Coming Soon -->
            <div class="ai-card">
                <div class="ai-card-header">
                    <div class="ai-card-title">
                        <i class="bi bi-search-heart"></i>
                        Tìm kiếm thông minh AI
                    </div>
                    <span class="ai-badge-coming">Coming Soon</span>
                </div>
                <div class="coming-soon-body">
                    <div class="coming-soon-icon">
                        <i class="bi bi-search-heart"></i>
                    </div>
                    <div class="coming-soon-title">Sắp ra mắt</div>
                    <p class="coming-soon-desc">
                        Tính năng tìm kiếm thông minh bằng AI sẽ giúp khách hàng tìm sản phẩm chính xác hơn thông qua ngôn ngữ tự nhiên. Tích hợp với Gemini API để hiểu ý định người dùng.
                    </p>
                </div>
            </div>

        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="${pageContext.request.contextPath}/assets/js/admin/ai-tools.js"></script>
</body>
</html>
