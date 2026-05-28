<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="Tài khoản của tôi — SmartShop" scope="request"/>
<c:set var="extraCss"  value="/assets/css/pages/profile.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<c:set var="ctx"      value="${pageContext.request.contextPath}"/>
<c:set var="tab"      value="${not empty param.tab ? param.tab : 'info'}"/>
<c:set var="initial"  value="${not empty sessionUser.fullname ? fn:toUpperCase(fn:substring(sessionUser.fullname,0,1)) : '?'}"/>

<main class="page-wrapper">
<div class="container">
    <div class="row g-4">

        <!-- ====== Sidebar (3) ====== -->
        <div class="col-lg-3">
            <div class="profile-sidebar">
                <div class="sidebar-user-block">
                    <div class="avatar-circle">${initial}</div>
                    <div class="sidebar-user-name">${sessionUser.fullname}</div>
                    <div class="sidebar-user-email">${sessionUser.email}</div>
                </div>
                <nav class="sidebar-menu">
                    <a href="${ctx}/profile?tab=info"     class="sidebar-menu-item ${'info'     eq tab ? 'active' : ''}"><i class="bi bi-person"></i>Thông tin tài khoản</a>
                    <a href="${ctx}/profile?tab=password" class="sidebar-menu-item ${'password' eq tab ? 'active' : ''}"><i class="bi bi-lock"></i>Đổi mật khẩu</a>
                    <a href="${ctx}/profile?tab=address"  class="sidebar-menu-item ${'address'  eq tab ? 'active' : ''}"><i class="bi bi-geo-alt"></i>Địa chỉ của tôi</a>
                    <a href="${ctx}/orders"               class="sidebar-menu-item"><i class="bi bi-receipt"></i>Đơn hàng</a>
                </nav>
            </div>
        </div>

        <!-- ====== Content (9) ====== -->
        <div class="col-lg-9">
            <div class="profile-content content-tabs">

                <%-- Flash messages --%>
                <c:if test="${not empty successMsg}">
                <div class="alert alert-success" style="border-radius:12px;font-size:14px;margin-bottom:16px;">
                    <i class="bi bi-check-circle me-2"></i>${successMsg}
                </div>
                </c:if>
                <c:if test="${not empty errorMsg}">
                <div class="alert alert-danger" style="border-radius:12px;font-size:14px;margin-bottom:16px;">
                    <i class="bi bi-exclamation-circle me-2"></i>${errorMsg}
                </div>
                </c:if>

                <ul class="nav nav-tabs" id="profileTabs">
                    <li class="nav-item"><button class="nav-link ${'info'     eq tab ? 'active' : ''}" data-bs-toggle="tab" data-bs-target="#tabInfo">Thông tin</button></li>
                    <li class="nav-item"><button class="nav-link ${'password' eq tab ? 'active' : ''}" data-bs-toggle="tab" data-bs-target="#tabPassword">Đổi mật khẩu</button></li>
                    <li class="nav-item"><button class="nav-link ${'address'  eq tab ? 'active' : ''}" data-bs-toggle="tab" data-bs-target="#tabAddress">Địa chỉ</button></li>
                </ul>

                <div class="tab-content">

                    <!-- ── Tab Thông tin ── -->
                    <div class="tab-pane fade ${'info' eq tab ? 'show active' : ''}" id="tabInfo">
                        <div class="tab-body">
                            <h6 class="fw-700 mb-4" style="font-size:16px;">Thông tin cá nhân</h6>
                            <form method="post" action="${ctx}/profile">
                                <input type="hidden" name="action" value="updateInfo">
                                <div class="row g-3 mb-3">
                                    <div class="col-md-6">
                                        <label class="form-label-md">Tên đăng nhập</label>
                                        <input type="text" class="form-ctrl" value="${sessionUser.username}" disabled>
                                        <div style="font-size:11px;color:var(--text-muted);margin-top:4px;">Tên đăng nhập không thể thay đổi</div>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label-md">Email</label>
                                        <input type="email" class="form-ctrl" name="email" value="${sessionUser.email}" required>
                                    </div>
                                </div>
                                <div class="row g-3 mb-4">
                                    <div class="col-md-12">
                                        <label class="form-label-md">Họ và tên</label>
                                        <input type="text" class="form-ctrl" name="fullname" value="${sessionUser.fullname}" required>
                                    </div>
                                </div>
                                <button type="submit" class="btn-save">
                                    <i class="bi bi-check-lg me-1"></i>Cập nhật thông tin
                                </button>
                            </form>
                        </div>
                    </div>

                    <!-- ── Tab Đổi mật khẩu ── -->
                    <div class="tab-pane fade ${'password' eq tab ? 'show active' : ''}" id="tabPassword">
                        <div class="tab-body">
                            <h6 class="fw-700 mb-4" style="font-size:16px;">Đổi mật khẩu</h6>
                            <form method="post" action="${ctx}/profile" style="max-width:440px;">
                                <input type="hidden" name="action" value="changePassword">
                                <div class="mb-3">
                                    <label class="form-label-md">Mật khẩu hiện tại</label>
                                    <div class="pwd-input-wrap">
                                        <input type="password" class="form-ctrl" id="curPwd" name="curPwd" placeholder="Nhập mật khẩu hiện tại" style="padding-right:40px;" required>
                                        <button type="button" class="pwd-toggle" onclick="togglePwd('curPwd',this)"><i class="bi bi-eye"></i></button>
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label-md">Mật khẩu mới</label>
                                    <div class="pwd-input-wrap">
                                        <input type="password" class="form-ctrl" id="newPwd" name="newPwd" placeholder="Nhập mật khẩu mới" style="padding-right:40px;" required>
                                        <button type="button" class="pwd-toggle" onclick="togglePwd('newPwd',this)"><i class="bi bi-eye"></i></button>
                                    </div>
                                    <div class="strength-bar-wrap"><div class="strength-bar" id="pwdStrBar"></div></div>
                                    <div class="strength-label" id="pwdStrLabel">Nhập mật khẩu mới để kiểm tra</div>
                                </div>
                                <div class="mb-4">
                                    <label class="form-label-md">Xác nhận mật khẩu mới</label>
                                    <div class="pwd-input-wrap">
                                        <input type="password" class="form-ctrl" id="confirmPwd" name="confirmPwd" placeholder="Nhập lại mật khẩu mới" style="padding-right:40px;" required>
                                        <button type="button" class="pwd-toggle" onclick="togglePwd('confirmPwd',this)"><i class="bi bi-eye"></i></button>
                                    </div>
                                </div>
                                <button type="submit" class="btn-save">
                                    <i class="bi bi-shield-lock me-1"></i>Đổi mật khẩu
                                </button>
                            </form>
                        </div>
                    </div>

                    <!-- ── Tab Địa chỉ ── -->
                    <div class="tab-pane fade ${'address' eq tab ? 'show active' : ''}" id="tabAddress">
                        <div class="tab-body">
                            <div class="d-flex align-items-center justify-content-between mb-4">
                                <h6 class="fw-700 mb-0" style="font-size:16px;">Địa chỉ giao hàng</h6>
                                <button type="button" class="btn-add-addr" onclick="toggleAddrForm()">
                                    <i class="bi bi-plus-circle me-1"></i>Thêm địa chỉ
                                </button>
                            </div>

                            <%-- Danh sách địa chỉ --%>
                            <c:choose>
                                <c:when test="${not empty addresses}">
                                    <c:forEach var="addr" items="${addresses}">
                                    <div class="addr-card">
                                        <div class="addr-card-info">
                                            <div class="addr-name">
                                                <i class="bi ${addr['default'] ? 'bi-geo-alt-fill text-primary' : 'bi-geo-alt'} me-1"></i>
                                                ${addr.fullname} — ${addr.phone}
                                                <c:if test="${addr['default']}">
                                                    <span class="badge-default">Mặc định</span>
                                                </c:if>
                                            </div>
                                            <p>${addr.detail}, ${addr.district}, ${addr.province}</p>
                                        </div>
                                        <div class="addr-actions">
                                            <%-- Đặt mặc định --%>
                                            <c:if test="${!addr['default']}">
                                            <form method="post" action="${ctx}/profile" style="display:inline;">
                                                <input type="hidden" name="action"    value="setDefault">
                                                <input type="hidden" name="addressId" value="${addr.id}">
                                                <button type="submit" class="btn-addr-edit" title="Đặt làm mặc định">
                                                    <i class="bi bi-pin me-1"></i>Mặc định
                                                </button>
                                            </form>
                                            </c:if>
                                            <%-- Xóa --%>
                                            <form method="post" action="${ctx}/profile" style="display:inline;"
                                                  onsubmit="return confirm('Xóa địa chỉ này?')">
                                                <input type="hidden" name="action"    value="deleteAddress">
                                                <input type="hidden" name="addressId" value="${addr.id}">
                                                <button type="submit" class="btn-addr-del">
                                                    <i class="bi bi-trash3 me-1"></i>Xóa
                                                </button>
                                            </form>
                                        </div>
                                    </div>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <p style="font-size:13px;color:var(--text-muted);">Bạn chưa có địa chỉ nào. Hãy thêm địa chỉ giao hàng.</p>
                                </c:otherwise>
                            </c:choose>

                            <!-- Form thêm địa chỉ mới -->
                            <div class="addr-form-collapse" id="addrFormCollapse">
                                <h6 style="font-size:14px;font-weight:700;margin-bottom:14px;">Thêm địa chỉ mới</h6>
                                <form method="post" action="${ctx}/profile">
                                    <input type="hidden" name="action" value="addAddress">
                                    <div class="row g-2">
                                        <div class="col-md-6">
                                            <label class="form-label-md">Họ và tên</label>
                                            <input type="text" class="form-ctrl" name="addrFullname" placeholder="Nguyễn Văn A" required>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label-md">Số điện thoại</label>
                                            <input type="tel" class="form-ctrl" name="addrPhone" placeholder="0912 345 678" required>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label-md">Tỉnh / Thành phố</label>
                                            <input type="text" class="form-ctrl" name="addrProvince" placeholder="Hà Nội" required>
                                        </div>
                                        <div class="col-md-6">
                                            <label class="form-label-md">Quận / Huyện</label>
                                            <input type="text" class="form-ctrl" name="addrDistrict" placeholder="Cầu Giấy" required>
                                        </div>
                                        <div class="col-12">
                                            <label class="form-label-md">Địa chỉ chi tiết</label>
                                            <input type="text" class="form-ctrl" name="addrDetail" placeholder="Số nhà, tên đường, phường..." required>
                                        </div>
                                    </div>
                                    <div class="mt-3 d-flex gap-2">
                                        <button type="submit" class="btn-save" style="font-size:13px;padding:9px 18px;">
                                            <i class="bi bi-check-lg me-1"></i>Lưu địa chỉ
                                        </button>
                                        <button type="button" class="btn btn-outline-secondary" style="border-radius:9px;font-size:13px;" onclick="toggleAddrForm()">Hủy</button>
                                    </div>
                                </form>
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
