/**
 * register.js — Chứa các chức năng tương tác cho trang Đăng ký tài khoản
 */

// 1. Hàm bật / tắt hiển thị mật khẩu (Ẩn/Hiện dấu chấm)
function togglePwd(fieldId, btn) {
    var input = document.getElementById(fieldId); // Tìm ô nhập mật khẩu
    var icon = btn.querySelector('i');            // Tìm thẻ chứa icon con mắt

    // Nếu đang bị ẩn (password) thì đổi sang dạng chữ (text) và thay icon
    if (input.type === 'password') { 
        input.type = 'text'; 
        icon.className = 'bi bi-eye-slash'; 
    } else { 
        // Ngược lại, ẩn đi thành dấu chấm
        input.type = 'password'; 
        icon.className = 'bi bi-eye'; 
    }
}

// 2. Kiểm tra độ mạnh của mật khẩu tự động khi người dùng gõ
document.getElementById('password').addEventListener('input', function() {
    var val = this.value; // Lấy mật khẩu người dùng vừa gõ
    var score = 0;        // Khởi tạo điểm sức mạnh = 0

    // Cộng điểm cho từng điều kiện
    if (val.length >= 8) score++;          // Có từ 8 ký tự trở lên
    if (/[A-Z]/.test(val)) score++;        // Có ít nhất 1 chữ in Hoa
    if (/[0-9]/.test(val)) score++;        // Có ít nhất 1 chữ số
    if (/[^A-Za-z0-9]/.test(val)) score++; // Có ít nhất 1 ký tự đặc biệt (!@#$...)

    var bar = document.getElementById('strengthBar');     // Thanh màu
    var label = document.getElementById('strengthLabel'); // Chữ báo mức độ

    // Cấu hình các mức độ tương ứng với điểm
    var configs = [
        {w:'0%',   bg:'#ccc',    t:'Nhập mật khẩu để kiểm tra độ mạnh'}, // 0 điểm
        {w:'25%',  bg:'#dc3545', t:'Yếu — Quá ngắn'},                   // 1 điểm (Màu đỏ)
        {w:'50%',  bg:'#fd7e14', t:'Trung bình — Thêm chữ hoa/số'},     // 2 điểm (Màu cam)
        {w:'75%',  bg:'#ffc107', t:'Khá — Thêm ký tự đặc biệt'},        // 3 điểm (Màu vàng)
        {w:'100%', bg:'#28a745', t:'Mạnh'}                              // 4 điểm (Màu xanh)
    ];

    // Áp dụng cấu hình lên thanh màu và chữ
    var c = configs[score];
    bar.style.width = c.w; 
    bar.style.background = c.bg; 
    label.textContent = c.t;
    label.style.color = c.bg;
});

// 3. Kiểm tra xem ô "Nhập lại mật khẩu" có khớp với ô trên không
document.getElementById('confirmPassword').addEventListener('input', function() {
    var pwd = document.getElementById('password').value; // Mật khẩu gốc
    
    // Nếu chưa nhập gì thì bỏ qua màu sắc
    if (this.value === '') {
        this.classList.remove('is-valid', 'is-invalid');
    } 
    // Nếu nhập giống hệt thì đánh dấu viền xanh lá (Hợp lệ)
    else if (this.value === pwd) {
        this.classList.add('is-valid'); 
        this.classList.remove('is-invalid');
    } 
    // Nếu nhập sai thì đánh dấu viền đỏ (Không hợp lệ)
    else {
        this.classList.add('is-invalid'); 
        this.classList.remove('is-valid');
    }
});

// 4. Nếu người dùng quay lại sửa ô mật khẩu gốc, cũng phải kiểm tra lại ô xác nhận
document.getElementById('password').addEventListener('input', function() {
    var confirmEl = document.getElementById('confirmPassword');
    
    // Nếu ô xác nhận chưa có chữ thì thôi không báo lỗi
    if (confirmEl.value === '') return;
    
    // So sánh lại 2 ô
    if (confirmEl.value === this.value) {
        confirmEl.classList.add('is-valid'); 
        confirmEl.classList.remove('is-invalid');
    } else {
        confirmEl.classList.add('is-invalid'); 
        confirmEl.classList.remove('is-valid');
    }
});

