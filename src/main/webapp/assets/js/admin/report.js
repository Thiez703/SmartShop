function switchTab(name, btn) {
    document.querySelectorAll('.tab-content-custom').forEach(function(t){ t.classList.remove('show'); });
    document.querySelectorAll('.report-tab').forEach(function(b){ b.classList.remove('active'); });
    document.getElementById('tab-' + name).classList.add('show');
    btn.classList.add('active');
}
