/**
 * Function này dùng để hiện icon mắt để hiện hoặc ẩn mat khẩu
 * @param fieldId
 * @param btn
 */

function togglePwd(fieldId, btn) {
    var input = document.getElementById(fieldId);
    var icon = btn.querySelector('i');
    if (input.type === 'password') {
        input.type = 'text';
        icon.className = 'bi bi-eye-slash';
    } else {
        input.type = 'password';
        icon.className = 'bi bi-eye';
    }
}
