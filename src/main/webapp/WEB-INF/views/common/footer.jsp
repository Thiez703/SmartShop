<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!-- ==================== FOOTER ==================== -->
<footer class="smartshop-footer">
    <div class="container">
        <div class="row g-4">

            <!-- Cột 1: Về SmartShop -->
            <div class="col-lg-4 col-md-6">
                <div class="footer-logo">
                    <i class="bi bi-bag-heart-fill"></i> SmartShop
                </div>
                <p class="footer-slogan">
                    Nền tảng thương mại điện tử mini — Mua sắm thông minh,<br>
                    giao hàng nhanh chóng, thanh toán an toàn.
                </p>
                <div class="social-icons">
                    <a class="social-icon" href="#" title="Facebook" aria-label="Facebook">
                        <i class="bi bi-facebook"></i>
                    </a>
                    <a class="social-icon" href="#" title="Instagram" aria-label="Instagram">
                        <i class="bi bi-instagram"></i>
                    </a>
                    <a class="social-icon" href="#" title="YouTube" aria-label="YouTube">
                        <i class="bi bi-youtube"></i>
                    </a>
                </div>
            </div>

            <!-- Cột 2: Hỗ trợ -->
            <div class="col-lg-2 col-md-3 col-6">
                <h6 class="footer-heading">Hỗ trợ</h6>
                <ul class="footer-links">
                    <li><a href="#">Trung tâm trợ giúp</a></li>
                    <li><a href="#">Hướng dẫn mua hàng</a></li>
                    <li><a href="#">Chính sách đổi trả</a></li>
                    <li><a href="#">Chính sách vận chuyển</a></li>
                    <li><a href="#">Bảo mật thông tin</a></li>
                </ul>
            </div>

            <!-- Cột 3: Danh mục -->
            <div class="col-lg-2 col-md-3 col-6">
                <h6 class="footer-heading">Danh mục</h6>
                <ul class="footer-links">
                    <li><a href="#"><i class="bi bi-phone me-1"></i> Điện thoại</a></li>
                    <li><a href="#"><i class="bi bi-laptop me-1"></i> Laptop</a></li>
                    <li><a href="#"><i class="bi bi-handbag me-1"></i> Thời trang</a></li>
                    <li><a href="#"><i class="bi bi-house me-1"></i> Nhà cửa</a></li>
                    <li><a href="#"><i class="bi bi-book me-1"></i> Sách</a></li>
                </ul>
            </div>

            <!-- Cột 4: Liên hệ -->
            <div class="col-lg-4 col-md-6">
                <h6 class="footer-heading">Liên hệ</h6>
                <ul class="footer-links" style="gap:10px;">
                    <li style="display:flex;gap:8px;align-items:flex-start;">
                        <i class="bi bi-geo-alt-fill" style="margin-top:2px;flex-shrink:0;"></i>
                        <span>FPT Polytechnic, Cái Răng, Cần Thơ</span>
                    </li>
                    <li style="display:flex;gap:8px;align-items:center;">
                        <i class="bi bi-telephone-fill" style="flex-shrink:0;"></i>
                        <a href="tel:1900xxxx">0865809287</a>
                    </li>
                    <li style="display:flex;gap:8px;align-items:center;">
                        <i class="bi bi-envelope-fill" style="flex-shrink:0;"></i>
                        <a href="mailto:support@smartshop.vn">huynhchithien151@gmail.com</a>
                    </li>
                    <li style="display:flex;gap:8px;align-items:center;">
                        <i class="bi bi-clock-fill" style="flex-shrink:0;"></i>
                        <span>T2–T7: 8:00 – 22:00</span>
                    </li>
                </ul>
            </div>

        </div><!-- /row -->
    </div><!-- /container -->

    <hr class="footer-divider">

    <div class="footer-bottom">
        &copy; 2026 SmartShop — Mua sắm thông minh &nbsp;|&nbsp;
        Được xây dựng bởi nhóm sinh viên FPT Polytechnic
    </div>
</footer>
<!-- END FOOTER -->

<!-- ==================== FLOATING ELEMENTS ==================== -->

<!-- Toast container -->
<div id="toast-container"></div>

<!-- Back to top button -->
<button id="backToTop" aria-label="Lên đầu trang"><i class="bi bi-arrow-up"></i></button>

<!-- Bootstrap 5 JS Bundle -->
<script src="${pageContext.request.contextPath}/assets/js/bootstrap.bundle.min.js"></script>

<!-- SmartShop Header Logic (Mini-cart & Notif) -->
<script src="${pageContext.request.contextPath}/assets/js/header-logic.js"></script>

<!-- Cart API — dùng chung cho mọi trang -->
<script src="${pageContext.request.contextPath}/assets/js/cartApi.js"></script>

<!-- ==================== HOME PAGE UI JS ==================== -->
<script src="${pageContext.request.contextPath}/assets/js/home.js"></script>

<!-- Page-specific JS (optional, set by including page) -->
<c:if test="${not empty extraJs}">
    <script src="${pageContext.request.contextPath}${extraJs}"></script>
</c:if>

</body>
</html>
