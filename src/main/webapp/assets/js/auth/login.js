/**
 * login.js — Chứa chức năng hỗ trợ cho trang Đăng nhập
 */

/**
 * 1. Hàm bật / tắt hiển thị mật khẩu
 * Dùng khi người dùng bấm vào biểu tượng con mắt trong ô nhập mật khẩu
 * 
 * @param {string} fieldId - ID của ô nhập mật khẩu (VD: 'password')
 * @param {HTMLElement} btn - Nút (button) con mắt mà người dùng vừa bấm
 */
function togglePwd(fieldId, btn) {
    // Tìm ô nhập mật khẩu bằng ID
    var input = document.getElementById(fieldId);
    
    // Lấy thẻ <i> chứa icon con mắt bên trong nút bấm
    var icon = btn.querySelector('i');
    
    // Kiểm tra xem ô input đang là dạng 'password' (đã bị ẩn bằng dấu chấm đen) hay không
    if (input.type === 'password') {
        // Đổi thành dạng 'text' để hiện chữ rõ ràng
        input.type = 'text';
        // Đổi icon con mắt thành hình con mắt bị gạch chéo
        icon.className = 'bi bi-eye-slash';
    } else {
        // Trả lại dạng 'password' để ẩn chữ đi
        input.type = 'password';
        // Đổi icon con mắt lại thành hình con mắt bình thường
        icon.className = 'bi bi-eye';
    }
}
