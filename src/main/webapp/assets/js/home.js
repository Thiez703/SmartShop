"use strict";

/* ──────────────────────────────────────────────
   1. ĐỔ BÓNG THANH MENU KHI CUỘN TRANG
   ────────────────────────────────────────────── */
(function () {
    let nav = document.getElementById('mainNav');
    if (!nav) return;
    
    // Bắt sự kiện cuộn chuột
    window.addEventListener('scroll', function() {
        // Nếu cuộn xuống quá 10px thì thêm class 'scrolled' để đổ bóng
        if (window.scrollY > 10) {
            nav.classList.add('scrolled');
        } else {
            nav.classList.remove('scrolled');
        }
    });
})();

/* ──────────────────────────────────────────────
   2. TRÌNH CHIẾU ẢNH CHẠY TỰ ĐỘNG (HERO SLIDER)
   ────────────────────────────────────────────── */
(function () {
    let slides = document.querySelectorAll('.slide');
    let dots = document.querySelectorAll('.dot');
    if (slides.length === 0) return;

    let current = 0; // Vị trí ảnh hiện tại
    let autoTimer = null; // Bộ đếm thời gian

    // Hàm chuyển đến một ảnh cụ thể
    function goTo(index) {
        // Tắt ảnh cũ
        slides[current].classList.remove('active');
        dots[current].classList.remove('active');
        
        // Tính toán vị trí ảnh mới (xoay vòng nếu quá giới hạn)
        current = (index + slides.length) % slides.length;
        
        // Bật ảnh mới
        slides[current].classList.add('active');
        dots[current].classList.add('active');
    }

    // Tự động chuyển ảnh sau mỗi 3 giây
    function startAuto() {
        autoTimer = setInterval(function() {
            goTo(current + 1);
        }, 3000);
    }

    // Khi người dùng tự bấm thì đặt lại thời gian để không bị chuyển ảnh ngay lập tức
    function resetAuto() {
        clearInterval(autoTimer);
        startAuto();
    }

    // Sự kiện Nút bấm Trái / Phải
    let btnPrev = document.querySelector('.slider-prev');
    let btnNext = document.querySelector('.slider-next');
    
    if (btnPrev) {
        btnPrev.addEventListener('click', function() {
            goTo(current - 1);
            resetAuto();
        });
    }
    
    if (btnNext) {
        btnNext.addEventListener('click', function() {
            goTo(current + 1);
            resetAuto();
        });
    }

    // Sự kiện khi bấm vào các dấu chấm tròn bên dưới
    dots.forEach(function(dot, i) {
        dot.addEventListener('click', function() {
            goTo(i);
            resetAuto();
        });
    });

    // Khởi động chạy lần đầu tiên
    goTo(0);
    startAuto();
})();

/* ──────────────────────────────────────────────
   3. ĐỒNG HỒ ĐẾM NGƯỢC (FLASH SALE)
   ────────────────────────────────────────────── */
(function () {
    let elH = document.getElementById('cd-h'); // Giờ
    let elM = document.getElementById('cd-m'); // Phút
    let elS = document.getElementById('cd-s'); // Giây
    if (!elH) return;

    // Đặt thời gian kết thúc là 23:59:59 đêm nay
    let end = new Date();
    end.setHours(23, 59, 59, 999);

    // Thêm số 0 vào trước nếu số < 10 (ví dụ: 9 -> 09)
    function pad(n) { 
        return String(n).padStart(2, '0'); 
    }

    // Hàm đếm ngược chạy mỗi giây
    function tick() {
        // Tính khoảng cách giữa thời gian hiện tại và lúc kết thúc (tính bằng mili-giây)
        let diff = end - Date.now();
        
        // Nếu đã hết giờ
        if (diff <= 0) { 
            elH.textContent = '00'; 
            elM.textContent = '00'; 
            elS.textContent = '00'; 
            return; 
        }
        
        // Chuyển đổi mili-giây sang Giờ, Phút, Giây
        let h = Math.floor(diff / 3600000);
        let m = Math.floor((diff % 3600000) / 60000);
        let s = Math.floor((diff % 60000) / 1000);
        
        // Hiển thị ra màn hình
        elH.textContent = pad(h);
        elM.textContent = pad(m);
        elS.textContent = pad(s);
    }
    
    // Khởi động đồng hồ
    tick();
    setInterval(tick, 1000);
})();

/* ──────────────────────────────────────────────
   4. THÊM VÀO GIỎ HÀNG VÀ HIỆN THÔNG BÁO (TOAST)
   ────────────────────────────────────────────── */

// Hàm tạo thông báo nhỏ hiện lên ở góc màn hình
function showToast(msg, icon) {
    let container = document.getElementById('toast-container');
    let toast = document.createElement('div');
    toast.className = 'toast-item';
    toast.innerHTML = (icon || '✅') + ' ' + msg;
    
    container.appendChild(toast);
    
    // Hiện thông báo ra (dùng setTimeout nhỏ để có hiệu ứng trượt)
    setTimeout(function() {
        toast.classList.add('show');
    }, 10);
    
    // Tự động tắt thông báo sau 2 giây
    setTimeout(function() {
        toast.classList.remove('show');
        // Xóa hoàn toàn khỏi HTML sau khi hiệu ứng mờ kết thúc
        setTimeout(function() {
            toast.remove();
        }, 350);
    }, 2000);
}

// Hàm này được gọi khi bấm nút "Thêm vào giỏ" trên HTML: onclick="addToCart(event, this)"
function addToCart(event, btn) {
    // Ngăn chặn sự kiện click lan ra ngoài (ví dụ bấm vào thẻ bao ngoài)
    if (event) {
        event.stopPropagation();
    }
    if (!btn) return;
    
    let productId = btn.dataset.id;
    let productName = btn.dataset.name || 'Sản phẩm';
    
    if (!productId) return;
    
    // Gọi API để lưu vào database
    CartAPI.addItem(productId, 1).then(function (result) {
        if (!result || result.redirected) return;
        
        // Nếu Server báo lỗi
        if (!result.ok) {
            showToast(result.error || 'Không thể thêm vào giỏ hàng', '❌');
            return;
        }
        
        // Nếu thành công
        showToast(productName + ' đã được thêm vào giỏ!');
    });
}

/* ──────────────────────────────────────────────
   5. BỘ XƯƠNG GIẢ (SKELETON) — ẨN KHI ĐÃ TẢI XONG
   ────────────────────────────────────────────── */
(function () {
    let skeletons = document.querySelectorAll('.skeleton-grid');
    let realGrid = document.querySelector('.real-product-grid');
    if (skeletons.length === 0 || !realGrid) return;
    
    // Nếu server đã trả về được các sản phẩm thật (nhúng sẵn bằng thẻ JSP)
    // thì ta tiến hành ẩn mấy khung xám xám nhấp nháy đi.
    if (realGrid.children.length > 0) {
        skeletons.forEach(function(skeleton) {
            skeleton.style.display = 'none';
        });
    }
})();
