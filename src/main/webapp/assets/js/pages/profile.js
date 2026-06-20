/**
 * profile.js — Chứa các chức năng tương tác cho trang Hồ sơ cá nhân (Đổi mật khẩu)
 */

// 1. Kiểm tra độ mạnh của mật khẩu mới tự động khi người dùng gõ
document.getElementById('newPwd').addEventListener('input', function() {
    var v = this.value; // Lấy mật khẩu mới mà người dùng vừa gõ
    var score = 0;      // Khởi tạo điểm sức mạnh = 0

    // Cộng điểm cho từng điều kiện đạt được
    if (v.length >= 8) score++;          // Có từ 8 ký tự trở lên
    if (/[A-Z]/.test(v)) score++;        // Có ít nhất 1 chữ in Hoa
    if (/[0-9]/.test(v)) score++;        // Có ít nhất 1 chữ số
    if (/[^A-Za-z0-9]/.test(v)) score++; // Có ít nhất 1 ký tự đặc biệt (!@#$...)

    var bar = document.getElementById('pwdStrBar');     // Thanh màu báo độ mạnh
    var lbl = document.getElementById('pwdStrLabel');   // Chữ báo mức độ (Yếu, Mạnh...)

    // Cấu hình các mức độ tương ứng với điểm
    var cfg = [
        {w:'0%',   bg:'#ccc',    t:'Nhập mật khẩu mới'},  // 0 điểm
        {w:'25%',  bg:'#dc3545', t:'Yếu'},                // 1 điểm (Màu đỏ)
        {w:'50%',  bg:'#fd7e14', t:'Trung bình'},         // 2 điểm (Màu cam)
        {w:'75%',  bg:'#ffc107', t:'Khá'},                // 3 điểm (Màu vàng)
        {w:'100%', bg:'#28a745', t:'Mạnh'}                // 4 điểm (Màu xanh)
    ];

    // Áp dụng cấu hình (màu sắc, độ dài thanh, chữ) lên giao diện
    bar.style.width = cfg[score].w; 
    bar.style.background = cfg[score].bg;
    lbl.textContent = cfg[score].t; 
    lbl.style.color = cfg[score].bg;
});
