function togglePwd(id, btn) {
    var input = document.getElementById(id);
    var icon = btn.querySelector('i');
    input.type = input.type === 'password' ? 'text' : 'password';
    icon.className = input.type === 'password' ? 'bi bi-eye' : 'bi bi-eye-slash';
}
document.getElementById('newPwd').addEventListener('input', function() {
    var v = this.value, score = 0;
    if (v.length >= 8) score++;
    if (/[A-Z]/.test(v)) score++;
    if (/[0-9]/.test(v)) score++;
    if (/[^A-Za-z0-9]/.test(v)) score++;
    var bar = document.getElementById('pwdStrBar'), lbl = document.getElementById('pwdStrLabel');
    var cfg = [
        {w:'0%',bg:'#ccc',t:'Nhập mật khẩu mới'},
        {w:'25%',bg:'#dc3545',t:'Yếu'},
        {w:'50%',bg:'#fd7e14',t:'Trung bình'},
        {w:'75%',bg:'#ffc107',t:'Khá'},
        {w:'100%',bg:'#28a745',t:'Mạnh'}
    ];
    bar.style.width = cfg[score].w; bar.style.background = cfg[score].bg;
    lbl.textContent = cfg[score].t; lbl.style.color = cfg[score].bg;
});
function toggleAddrForm() {
    document.getElementById('addrFormCollapse').classList.toggle('show');
}
// Sidebar nav sync with tabs
document.querySelectorAll('[data-bs-toggle="tab"]').forEach(function(btn, idx) {
    btn.addEventListener('shown.bs.tab', function() {
        document.querySelectorAll('.sidebar-menu-item').forEach(function(it) { it.classList.remove('active'); });
        document.querySelectorAll('.sidebar-menu-item')[idx].classList.add('active');
    });
});
