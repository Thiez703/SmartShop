function togglePwd(fieldId, btn) {
    var input = document.getElementById(fieldId);
    var icon = btn.querySelector('i');
    if (input.type === 'password') { input.type = 'text'; icon.className = 'bi bi-eye-slash'; }
    else { input.type = 'password'; icon.className = 'bi bi-eye'; }
}

// Password strength
document.getElementById('password').addEventListener('input', function() {
    var val = this.value;
    var score = 0;
    if (val.length >= 8) score++;
    if (/[A-Z]/.test(val)) score++;
    if (/[0-9]/.test(val)) score++;
    if (/[^A-Za-z0-9]/.test(val)) score++;
    var bar = document.getElementById('strengthBar');
    var label = document.getElementById('strengthLabel');
    var configs = [
        {w:'0%',bg:'#ccc',t:'Nhập mật khẩu để kiểm tra độ mạnh'},
        {w:'25%',bg:'#dc3545',t:'Yếu — Quá ngắn'},
        {w:'50%',bg:'#fd7e14',t:'Trung bình — Thêm chữ hoa/số'},
        {w:'75%',bg:'#ffc107',t:'Khá — Thêm ký tự đặc biệt'},
        {w:'100%',bg:'#28a745',t:'Mạnh'}
    ];
    var c = configs[score];
    bar.style.width = c.w; bar.style.background = c.bg; label.textContent = c.t;
    label.style.color = c.bg;
});

// Realtime confirm password check
document.getElementById('confirmPassword').addEventListener('input', function() {
    var pwd = document.getElementById('password').value;
    if (this.value === '') {
        this.classList.remove('is-valid', 'is-invalid');
    } else if (this.value === pwd) {
        this.classList.add('is-valid'); this.classList.remove('is-invalid');
    } else {
        this.classList.add('is-invalid'); this.classList.remove('is-valid');
    }
});

// Re-validate confirm when password changes
document.getElementById('password').addEventListener('input', function() {
    var confirmEl = document.getElementById('confirmPassword');
    if (confirmEl.value === '') return;
    if (confirmEl.value === this.value) {
        confirmEl.classList.add('is-valid'); confirmEl.classList.remove('is-invalid');
    } else {
        confirmEl.classList.add('is-invalid'); confirmEl.classList.remove('is-valid');
    }
});

