<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="Tài khoản của tôi — SmartShop" scope="request"/>
<c:set var="extraCss" value="/assets/css/pages/profile.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<main class="page-wrapper">
<div class="container">
    <div class="row g-4">
        <!-- Sidebar (3) -->
        <div class="col-lg-3">
            <div class="profile-sidebar">
                <div class="sidebar-user-block">
                    <div class="avatar-circle">N</div>
                    <div class="sidebar-user-name">Nguyễn Văn An</div>
                    <div class="sidebar-user-email">nguyenvan@email.com</div>
                </div>
                <nav class="sidebar-menu">
                    <a href="#" class="sidebar-menu-item active"><i class="bi bi-person"></i>Thông tin tài khoản</a>
                    <a href="#" class="sidebar-menu-item"><i class="bi bi-lock"></i>Đổi mật khẩu</a>
                    <a href="#" class="sidebar-menu-item"><i class="bi bi-geo-alt"></i>Địa chỉ của tôi</a>
                    <a href="${pageContext.request.contextPath}/orders" class="sidebar-menu-item"><i class="bi bi-receipt"></i>Đơn hàng</a>
                </nav>
            </div>
        </div>

        <!-- Content (9) -->
        <div class="col-lg-9">
            <div class="profile-content content-tabs">
                <ul class="nav nav-tabs" id="profileTabs">
                    <li class="nav-item"><button class="nav-link active" data-bs-toggle="tab" data-bs-target="#tabInfo">Thông tin</button></li>
                    <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabPassword">Đổi mật khẩu</button></li>
                    <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabAddress">Địa chỉ</button></li>
                </ul>
                <div class="tab-content">

                    <!-- Tab Thông tin -->
                    <div class="tab-pane fade show active" id="tabInfo">
                        <div class="tab-body">
                            <h6 class="fw-700 mb-4" style="font-size:16px;">Thông tin cá nhân</h6>
                            <form>
                                <div class="row g-3 mb-3">
                                    <div class="col-md-6">
                                        <label class="form-label-md">Tên đăng nhập</label>
                                        <input type="text" class="form-ctrl" value="nguyenvan" disabled>
                                        <div style="font-size:11px;color:var(--text-muted);margin-top:4px;">Tên đăng nhập không thể thay đổi</div>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label-md">Email</label>
                                        <input type="email" class="form-ctrl" value="nguyenvan@email.com">
                                    </div>
                                </div>
                                <div class="row g-3 mb-4">
                                    <div class="col-md-12">
                                        <label class="form-label-md">Họ và tên</label>
                                        <input type="text" class="form-ctrl" value="Nguyễn Văn An">
                                    </div>
                                </div>
                                <button type="submit" class="btn-save">
                                    <i class="bi bi-check-lg me-1"></i>Cập nhật thông tin
                                </button>
                            </form>
                        </div>
                    </div>

                    <!-- Tab Đổi mật khẩu -->
                    <div class="tab-pane fade" id="tabPassword">
                        <div class="tab-body">
                            <h6 class="fw-700 mb-4" style="font-size:16px;">Đổi mật khẩu</h6>
                            <form style="max-width:440px;">
                                <div class="mb-3">
                                    <label class="form-label-md">Mật khẩu hiện tại</label>
                                    <div class="pwd-input-wrap">
                                        <input type="password" class="form-ctrl" id="curPwd" placeholder="Nhập mật khẩu hiện tại" style="padding-right:40px;">
                                        <button type="button" class="pwd-toggle" onclick="togglePwd('curPwd', this)"><i class="bi bi-eye"></i></button>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label-md">Mật khẩu mới</label>
                                    <div class="pwd-input-wrap">
                                        <input type="password" class="form-ctrl" id="newPwd" placeholder="Nhập mật khẩu mới" style="padding-right:40px;">
                                        <button type="button" class="pwd-toggle" onclick="togglePwd('newPwd', this)"><i class="bi bi-eye"></i></button>
                                    </div>
                                    <div class="strength-bar-wrap"><div class="strength-bar" id="pwdStrBar"></div></div>
                                    <div class="strength-label" id="pwdStrLabel">Nhập mật khẩu mới để kiểm tra</div>
                                </div>
                                <div class="mb-4">
                                    <label class="form-label-md">Xác nhận mật khẩu mới</label>
                                    <div class="pwd-input-wrap">
                                        <input type="password" class="form-ctrl" id="confirmPwd" placeholder="Nhập lại mật khẩu mới" style="padding-right:40px;">
                                        <button type="button" class="pwd-toggle" onclick="togglePwd('confirmPwd', this)"><i class="bi bi-eye"></i></button>
                                    </div>
                                </div>
                                <button type="submit" class="btn-save">
                                    <i class="bi bi-shield-lock me-1"></i>Đổi mật khẩu
                                </button>
                            </form>
                        </div>
                    </div>

                    <!-- Tab Địa chỉ -->
                    <div class="tab-pane fade" id="tabAddress">
                        <div class="tab-body">
                            <div class="d-flex align-items-center justify-content-between mb-4">
                                <h6 class="fw-700 mb-0" style="font-size:16px;">Địa chỉ giao hàng</h6>
                                <button class="btn-add-addr" onclick="toggleAddrForm()">
                                    <i class="bi bi-plus-circle me-1"></i>Thêm địa chỉ
                                </button>
                            </div>

                            <!-- Address 1 -->
                            <div class="addr-card">
                                <div class="addr-card-info">
                                    <div class="addr-name">
                                        <i class="bi bi-geo-alt-fill text-primary me-1"></i>
                                        Nguyễn Văn An — 0912 345 678
                                        <span class="badge-default">Mặc định</span>
                                    </div>
                                    <p>17 Duy Tân, Cầu Giấy, Hà Nội</p>
                                </div>
                                <div class="addr-actions">
                                    <button class="btn-addr-edit"><i class="bi bi-pencil me-1"></i>Sửa</button>
                                    <button class="btn-addr-del"><i class="bi bi-trash3 me-1"></i>Xóa</button>
                                </div>
                            </div>

                            <!-- Address 2 -->
                            <div class="addr-card">
                                <div class="addr-card-info">
                                    <div class="addr-name">
                                        <i class="bi bi-geo-alt me-1" style="color:var(--text-muted);"></i>
                                        Nguyễn Văn An — 0987 654 321
                                    </div>
                                    <p>123 Nguyễn Trãi, Thanh Xuân, Hà Nội</p>
                                </div>
                                <div class="addr-actions">
                                    <button class="btn-addr-edit"><i class="bi bi-pencil me-1"></i>Sửa</button>
                                    <button class="btn-addr-del"><i class="bi bi-trash3 me-1"></i>Xóa</button>
                                </div>
                            </div>

                            <!-- Add form -->
                            <div class="addr-form-collapse" id="addrFormCollapse">
                                <h6 style="font-size:14px;font-weight:700;margin-bottom:14px;">Thêm địa chỉ mới</h6>
                                <div class="row g-2">
                                    <div class="col-md-6">
                                        <label class="form-label-md">Họ và tên</label>
                                        <input type="text" class="form-ctrl" placeholder="Nguyễn Văn A">
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label-md">Số điện thoại</label>
                                        <input type="tel" class="form-ctrl" placeholder="0912 345 678">
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label-md">Tỉnh / Thành phố</label>
                                        <select class="form-ctrl"><option>Hà Nội</option><option>TP. Hồ Chí Minh</option><option>Đà Nẵng</option></select>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label-md">Quận / Huyện</label>
                                        <input type="text" class="form-ctrl" placeholder="Cầu Giấy">
                                    </div>
                                    <div class="col-12">
                                        <label class="form-label-md">Địa chỉ chi tiết</label>
                                        <input type="text" class="form-ctrl" placeholder="Số nhà, tên đường, phường...">
                                    </div>
                                </div>
                                <div class="mt-3 d-flex gap-2">
                                    <button class="btn-save" style="font-size:13px;padding:9px 18px;"><i class="bi bi-check-lg me-1"></i>Lưu địa chỉ</button>
                                    <button type="button" class="btn btn-outline-secondary" style="border-radius:9px;font-size:13px;" onclick="toggleAddrForm()">Hủy</button>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>
            </div>
        </div>
    </div>
</div>
</main>

<c:set var="extraJs" value="/assets/js/pages/profile.js" scope="request"/>
<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
