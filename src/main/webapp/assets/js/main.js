"use strict";

/* ──────────────────────────────────────────────
   1. NAVBAR SHADOW KHI SCROLL
   ────────────────────────────────────────────── */
(function () {
    const nav = document.getElementById('mainNav');
    if (!nav) return;
    const onScroll = () => {
        nav.classList.toggle('scrolled', window.scrollY > 10);
    };
    window.addEventListener('scroll', onScroll, { passive: true });
})();

/* ──────────────────────────────────────────────
   2. HERO SLIDER — tự động 3 giây, prev/next, dots
   ────────────────────────────────────────────── */
(function () {
    const slides = document.querySelectorAll('.slide');
    const dots   = document.querySelectorAll('.dot');
    if (!slides.length) return;

    let current   = 0;
    let autoTimer = null;

    function goTo(n) {
        slides[current].classList.remove('active');
        dots[current].classList.remove('active');
        current = (n + slides.length) % slides.length;
        slides[current].classList.add('active');
        dots[current].classList.add('active');
    }

    function startAuto() {
        autoTimer = setInterval(() => goTo(current + 1), 3000);
    }
    function resetAuto() {
        clearInterval(autoTimer);
        startAuto();
    }

    // Nút prev / next
    const btnPrev = document.querySelector('.slider-prev');
    const btnNext = document.querySelector('.slider-next');
    if (btnPrev) btnPrev.addEventListener('click', () => { goTo(current - 1); resetAuto(); });
    if (btnNext) btnNext.addEventListener('click', () => { goTo(current + 1); resetAuto(); });

    // Dots
    dots.forEach((dot, i) => {
        dot.addEventListener('click', () => { goTo(i); resetAuto(); });
    });

    // Khởi động
    goTo(0);
    startAuto();
})();

/* ──────────────────────────────────────────────
   3. FLASH SALE — COUNTDOWN TIMER
   ────────────────────────────────────────────── */
(function () {
    const elH = document.getElementById('cd-h');
    const elM = document.getElementById('cd-m');
    const elS = document.getElementById('cd-s');
    if (!elH) return;

    // Kết thúc vào 23:59:59 hôm nay
    const end = new Date();
    end.setHours(23, 59, 59, 999);

    function pad(n) { return String(n).padStart(2, '0'); }

    function tick() {
        const diff = end - Date.now();
        if (diff <= 0) { elH.textContent = '00'; elM.textContent = '00'; elS.textContent = '00'; return; }
        const h = Math.floor(diff / 3_600_000);
        const m = Math.floor((diff % 3_600_000) / 60_000);
        const s = Math.floor((diff % 60_000) / 1_000);
        elH.textContent = pad(h);
        elM.textContent = pad(m);
        elS.textContent = pad(s);
    }
    tick();
    setInterval(tick, 1000);
})();

/* ──────────────────────────────────────────────
   4. PRODUCT TABS (Tất cả / Mới nhất / Bán chạy / Giá tốt)
   ────────────────────────────────────────────── */
(function () {
    const tabBtns = document.querySelectorAll('.tab-btn');
    tabBtns.forEach(btn => {
        btn.addEventListener('click', function () {
            tabBtns.forEach(b => b.classList.remove('active'));
            this.classList.add('active');
            // Gửi request lọc (Sprint 2+) — hiện tại chỉ đổi active tab
            const filter = this.dataset.filter;
            console.log('[SmartShop] Tab filter:', filter);
        });
    });
})();

/* ──────────────────────────────────────────────
   5. WISHLIST TOGGLE (❤️)
   ────────────────────────────────────────────── */
document.addEventListener('click', function (e) {
    const btn = e.target.closest('.btn-wishlist');
    if (!btn) return;
    btn.classList.toggle('active');
    btn.innerHTML = btn.classList.contains('active')
        ? '<i class="bi bi-heart-fill"></i>'
        : '<i class="bi bi-heart"></i>';
});

/* ──────────────────────────────────────────────
   6. THÊM VÀO GIỎ HÀNG + TOAST
   ────────────────────────────────────────────── */
function showToast(msg) {
    const container = document.getElementById('toast-container');
    const toast = document.createElement('div');
    toast.className = 'toast-item';
    toast.innerHTML = '✅ ' + msg;
    container.appendChild(toast);
    // Kích hoạt animation
    requestAnimationFrame(() => {
        requestAnimationFrame(() => toast.classList.add('show'));
    });
    // Tự ẩn sau 2 giây
    setTimeout(() => {
        toast.classList.remove('show');
        setTimeout(() => toast.remove(), 350);
    }, 2000);
}

document.addEventListener('click', function (e) {
    const btn = e.target.closest('.btn-add-cart');
    if (!btn) return;
    e.preventDefault();
    const productName = btn.dataset.name || 'Sản phẩm';
    const productId   = btn.dataset.id;

    // Cập nhật badge giỏ hàng
    const badge = document.getElementById('cartCount');
    if (badge) {
        const count = parseInt(badge.textContent || '0', 10);
        badge.textContent = count + 1;
    }

    showToast(productName + ' đã được thêm vào giỏ!');

    // TODO Sprint 2+: gọi /cart/add?productId=xxx qua fetch API
    if (productId) {
        console.log('[SmartShop] Add to cart, productId:', productId);
    }
});

/* ──────────────────────────────────────────────
   7. BACK TO TOP BUTTON
   ────────────────────────────────────────────── */
(function () {
    const btn = document.getElementById('backToTop');
    if (!btn) return;
    window.addEventListener('scroll', () => {
        btn.classList.toggle('show', window.scrollY > 300);
    }, { passive: true });
    btn.addEventListener('click', () => {
        window.scrollTo({ top: 0, behavior: 'smooth' });
    });
})();

/* ──────────────────────────────────────────────
   8. SKELETON → ẨN sau khi nội dung sẵn sàng
   ────────────────────────────────────────────── */
(function () {
    const skeletons = document.querySelectorAll('.skeleton-grid');
    const realGrid  = document.querySelector('.real-product-grid');
    if (!skeletons.length || !realGrid) return;
    // Nếu server trả về sản phẩm thật → ẩn skeleton ngay
    if (realGrid.children.length > 0) {
        skeletons.forEach(s => s.style.display = 'none');
    }
})();
