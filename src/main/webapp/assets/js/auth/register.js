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

// Realtime validation
function validateField(input, validFn, errMsg) {
    input.addEventListener('blur', function() {
        if (validFn(this.value)) { this.classList.add('is-valid'); this.classList.remove('is-invalid'); }
        else { this.classList.add('is-invalid'); this.classList.remove('is-valid'); }
    });
}
validateField(document.getElementById('username'), function(v){ return v.trim().length >= 4; }, '');
validateField(document.getElementById('fullname'), function(v){ return v.trim().length >= 2; }, '');
validateField(document.getElementById('email'), function(v){ return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v); }, '');

document.getElementById('registerForm').addEventListener('submit', function(e) {
    var valid = true;
    var fields = [
        { el: document.getElementById('username'), fn: function(v){ return v.trim().length >= 4; } },
        { el: document.getElementById('fullname'), fn: function(v){ return v.trim().length >= 2; } },
        { el: document.getElementById('email'), fn: function(v){ return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v); } },
        { el: document.getElementById('password'), fn: function(v){ return v.length >= 6; } }
    ];
    fields.forEach(function(f) {
        if (f.fn(f.el.value)) { f.el.classList.add('is-valid'); f.el.classList.remove('is-invalid'); }
        else { f.el.classList.add('is-invalid'); f.el.classList.remove('is-valid'); valid = false; }
    });
    if (!document.getElementById('terms').checked) {
        alert('Vui lòng đồng ý với điều khoản dịch vụ'); valid = false;
    }
    if (!valid) e.preventDefault();
});
