<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Chi tiết sản phẩm — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/product-detail.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="page-wrapper">
<div class="container">

    <!-- Breadcrumb -->
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/"><i class="bi bi-house-door me-1"></i>Trang chủ</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/products">Sản phẩm</a></li>
            <li class="breadcrumb-item active" style="font-size:13px;">Điện thoại XYZ Pro Max</li>
        </ol>
    </nav>

    <!-- Main product section -->
    <div class="row g-4 mb-4">

        <!-- Gallery (col 5) -->
        <div class="col-lg-5">
            <div class="gallery-main" id="galleryMain">
                <img id="mainImg" src="https://placehold.co/500x500/F5F7FA/F37021?text=SP+1" alt="Ảnh sản phẩm">
                <button class="gallery-nav prev" onclick="changeImg(-1)" aria-label="Ảnh trước"><i class="bi bi-chevron-left"></i></button>
                <button class="gallery-nav next" onclick="changeImg(1)" aria-label="Ảnh tiếp"><i class="bi bi-chevron-right"></i></button>
            </div>
            <div class="gallery-thumbs">
                <div class="gallery-thumb active" onclick="setImg(0, this)"><img src="https://placehold.co/80x80/F5F7FA/F37021?text=1" alt="thumb1"></div>
                <div class="gallery-thumb" onclick="setImg(1, this)"><img src="https://placehold.co/80x80/E3F2FD/0066B3?text=2" alt="thumb2"></div>
                <div class="gallery-thumb" onclick="setImg(2, this)"><img src="https://placehold.co/80x80/E8F5E9/2E7D32?text=3" alt="thumb3"></div>
                <div class="gallery-thumb" onclick="setImg(3, this)"><img src="https://placehold.co/80x80/FFF3E0/F37021?text=4" alt="thumb4"></div>
            </div>
        </div>

        <!-- Product info (col 7) -->
        <div class="col-lg-7">
            <div class="product-detail-name">Điện thoại XYZ Pro Max 256GB — Chip A18, Camera 200MP</div>

            <div class="product-meta">
                <div class="rating-stars">
                    <i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-half"></i>
                </div>
                <span class="rating-count">4.8 (128 đánh giá)</span>
                <span class="sold-count"><i class="bi bi-bag-check me-1"></i>Đã bán 1.234</span>
            </div>

            <div class="price-block">
                <span class="price-sale">7.990.000₫</span>
                <span class="price-original">12.000.000₫</span>
                <span class="discount-badge">-33%</span>
            </div>

            <div class="product-tags">
                <span class="product-tag tag-ship"><i class="bi bi-truck-front-fill"></i> Freeship toàn quốc</span>
                <span class="product-tag tag-stock"><i class="bi bi-check-circle-fill"></i> Còn hàng (48 sp)</span>
            </div>

            <div class="product-desc-short">
                Điện thoại cao cấp với chip A18 mạnh mẽ, camera 200MP chụp ảnh sắc nét, pin 5000mAh cho ngày dài năng động. Màn hình AMOLED 6.7" 120Hz siêu mượt.
            </div>

            <!-- Qty -->
            <div class="qty-wrap">
                <span class="qty-label">Số lượng:</span>
                <button class="qty-btn minus" onclick="changeQty(-1)" aria-label="Giảm"><i class="bi bi-dash"></i></button>
                <input type="number" class="qty-input" id="qtyInput" value="1" min="1" max="99">
                <button class="qty-btn plus" onclick="changeQty(1)" aria-label="Tăng"><i class="bi bi-plus"></i></button>
            </div>

            <!-- Action buttons -->
            <div class="action-btns">
                <button class="btn-add-to-cart" data-id="1" data-name="Điện thoại XYZ Pro Max">
                    <i class="bi bi-cart-plus me-2"></i>Thêm vào giỏ
                </button>
                <a href="${pageContext.request.contextPath}/checkout" class="btn-buy-now">
                    <i class="bi bi-bag-check me-2"></i>Mua ngay
                </a>
            </div>

            <div class="guarantee-note">
                <i class="bi bi-shield-check me-2 text-success"></i>
                Bảo đảm chính hãng — Đổi trả 7 ngày — Bảo hành 12 tháng
            </div>
        </div>
    </div>

    <!-- Detail Tabs -->
    <div class="detail-tabs">
        <ul class="nav nav-tabs" id="detailTabs" role="tablist">
            <li class="nav-item"><button class="nav-link active" data-bs-toggle="tab" data-bs-target="#tabDesc">Mô tả</button></li>
            <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabSpec">Thông số</button></li>
            <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabReview">Đánh giá (128)</button></li>
        </ul>
        <div class="tab-content">
            <!-- Tab Mô tả -->
            <div class="tab-pane fade show active" id="tabDesc">
                <p style="font-size:14px;line-height:1.9;color:var(--text);">
                    Điện thoại XYZ Pro Max được trang bị chip A18 thế hệ mới nhất, mang lại hiệu suất vượt trội trong mọi tác vụ từ chơi game đến xử lý ảnh và video. Màn hình Super AMOLED 6.7 inch độ phân giải 2K với tần số quét 120Hz cho trải nghiệm hiển thị tuyệt đỉnh.
                </p>
                <ul style="font-size:14px;line-height:2;color:var(--text);">
                    <li><i class="bi bi-check-circle-fill text-success me-2"></i>Camera chính 200MP, chụp ảnh sắc nét kể cả ban đêm</li>
                    <li><i class="bi bi-check-circle-fill text-success me-2"></i>Pin 5000mAh, sạc nhanh 67W đầy trong 45 phút</li>
                    <li><i class="bi bi-check-circle-fill text-success me-2"></i>Kháng nước, kháng bụi chuẩn IP68</li>
                    <li><i class="bi bi-check-circle-fill text-success me-2"></i>RAM 12GB, bộ nhớ trong 256GB</li>
                </ul>
            </div>
            <!-- Tab Thông số -->
            <div class="tab-pane fade" id="tabSpec">
                <table class="table table-bordered" style="font-size:14px;">
                    <tbody>
                        <tr><td class="fw-600 bg-light" style="width:35%;">Màn hình</td><td>6.7" AMOLED 120Hz 2K</td></tr>
                        <tr><td class="fw-600 bg-light">Chip</td><td>A18 Bionic (3nm)</td></tr>
                        <tr><td class="fw-600 bg-light">RAM</td><td>12 GB</td></tr>
                        <tr><td class="fw-600 bg-light">Bộ nhớ trong</td><td>256 GB (UFS 4.0)</td></tr>
                        <tr><td class="fw-600 bg-light">Camera sau</td><td>200MP + 50MP + 12MP</td></tr>
                        <tr><td class="fw-600 bg-light">Camera trước</td><td>32MP, tự động lấy nét</td></tr>
                        <tr><td class="fw-600 bg-light">Pin</td><td>5000mAh, sạc nhanh 67W</td></tr>
                        <tr><td class="fw-600 bg-light">Kháng nước</td><td>IP68</td></tr>
                        <tr><td class="fw-600 bg-light">Hệ điều hành</td><td>Android 15</td></tr>
                        <tr><td class="fw-600 bg-light">Kích thước</td><td>164.2 x 74.6 x 8.9 mm, 198g</td></tr>
                    </tbody>
                </table>
            </div>
            <!-- Tab Đánh giá -->
            <div class="tab-pane fade" id="tabReview">
                <div class="review-overview">
                    <div class="review-score">
                        <div class="score">4.8</div>
                        <div class="star-row"><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-half"></i></div>
                        <div class="total">128 đánh giá</div>
                    </div>
                    <div class="review-bars">
                        <div class="review-bar-row"><span>5</span><i class="bi bi-star-fill" style="color:#FFA726;font-size:11px;"></i><div class="bar"><div class="fill" style="width:78%"></div></div><span class="pct">78%</span></div>
                        <div class="review-bar-row"><span>4</span><i class="bi bi-star-fill" style="color:#FFA726;font-size:11px;"></i><div class="bar"><div class="fill" style="width:14%"></div></div><span class="pct">14%</span></div>
                        <div class="review-bar-row"><span>3</span><i class="bi bi-star-fill" style="color:#FFA726;font-size:11px;"></i><div class="bar"><div class="fill" style="width:5%"></div></div><span class="pct">5%</span></div>
                        <div class="review-bar-row"><span>2</span><i class="bi bi-star-fill" style="color:#FFA726;font-size:11px;"></i><div class="bar"><div class="fill" style="width:2%"></div></div><span class="pct">2%</span></div>
                        <div class="review-bar-row"><span>1</span><i class="bi bi-star-fill" style="color:#FFA726;font-size:11px;"></i><div class="bar"><div class="fill" style="width:1%"></div></div><span class="pct">1%</span></div>
                    </div>
                </div>
                <!-- Review items -->
                <div class="review-item">
                    <div class="d-flex align-items-center gap-3 mb-2">
                        <div class="review-avatar">N</div>
                        <div>
                            <div class="review-name">Nguyễn Văn An</div>
                            <div class="review-stars"><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i></div>
                        </div>
                        <span class="review-date ms-auto">20/05/2025</span>
                    </div>
                    <div class="review-text">Sản phẩm rất tốt, đóng gói cẩn thận, giao hàng nhanh. Camera chụp đẹp hơn mong đợi, pin trâu dùng cả ngày thoải mái. Rất hài lòng!</div>
                </div>
                <div class="review-item">
                    <div class="d-flex align-items-center gap-3 mb-2">
                        <div class="review-avatar" style="background:var(--secondary);">T</div>
                        <div>
                            <div class="review-name">Trần Thị Bích</div>
                            <div class="review-stars"><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star"></i></div>
                        </div>
                        <span class="review-date ms-auto">18/05/2025</span>
                    </div>
                    <div class="review-text">Máy đẹp, chạy mượt. Nhược điểm nhỏ là cục sạc hơi nóng. Nhìn chung vẫn rất đáng mua ở tầm giá này.</div>
                </div>
                <div class="review-item">
                    <div class="d-flex align-items-center gap-3 mb-2">
                        <div class="review-avatar" style="background:#2E7D32;">L</div>
                        <div>
                            <div class="review-name">Lê Minh Khoa</div>
                            <div class="review-stars"><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i></div>
                        </div>
                        <span class="review-date ms-auto">15/05/2025</span>
                    </div>
                    <div class="review-text">Màn hình hiển thị tuyệt vời, chơi game siêu mượt. SmartShop giao hàng đúng hẹn, sản phẩm chính hãng 100%.</div>
                </div>
                <button class="btn-load-more mx-auto">
                    <i class="bi bi-chevron-down"></i> Xem thêm đánh giá
                </button>
            </div>
        </div>
    </div>

    <!-- Related products -->
    <div class="related-section">
        <div class="section-title">Sản phẩm <span>liên quan</span></div>
        <div class="row g-3">
            <c:forEach begin="2" end="5" var="r">
            <div class="col-6 col-md-3">
                <div class="related-card" onclick="location.href='${pageContext.request.contextPath}/product?id=${r}'">
                    <div class="related-img"><img src="https://placehold.co/250x250/F5F7FA/BDBDBD?text=SP+${r}" alt="SP ${r}" loading="lazy"></div>
                    <div class="related-info">
                        <div class="related-name">Sản phẩm liên quan ${r} — Phiên bản cao cấp</div>
                        <div class="product-price-wrap mt-1">
                            <span class="price-sale" style="font-size:15px;">${r * 1990000}₫</span>
                            <span class="price-original" style="font-size:12px;">${r * 2990000}₫</span>
                        </div>
                    </div>
                </div>
            </div>
            </c:forEach>
        </div>
    </div>

</div>
</main>

<c:set var="extraJs" value="/assets/js/pages/product-detail.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
