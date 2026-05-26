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

// Client-side validation demo
document.getElementById('loginForm').addEventListener('submit', function(e) {
    var valid = true;
    var username = document.getElementById('username');
    var password = document.getElementById('password');
    if (!username.value.trim()) {
        username.classList.add('is-invalid');
        valid = false;
    } else {
        username.classList.remove('is-invalid');
    }
    if (!password.value.trim()) {
        password.classList.add('is-invalid');
        valid = false;
    } else {
        password.classList.remove('is-invalid');
    }
    if (!valid) e.preventDefault();
});
