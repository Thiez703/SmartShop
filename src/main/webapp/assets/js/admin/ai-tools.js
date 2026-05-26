// Tag input
document.getElementById('tagInput').addEventListener('keydown', function(e) {
    if (e.key === 'Enter' && this.value.trim()) {
        e.preventDefault();
        var tag = document.createElement('span');
        tag.className = 'tag-item';
        tag.innerHTML = this.value.trim() + ' <button type="button" onclick="removeTag(this)"><i class="bi bi-x"></i></button>';
        document.getElementById('tagsWrap').insertBefore(tag, this);
        this.value = '';
    }
});
function removeTag(btn) { btn.closest('.tag-item').remove(); }

function generateDesc() {
    var name = document.getElementById('productName').value.trim();
    if (!name) { alert('Vui lòng nhập tên sản phẩm!'); return; }
    var btn = document.getElementById('btnGenerate');
    var spinner = document.getElementById('genSpinner');
    btn.disabled = true;
    spinner.style.display = 'inline-block';
    document.getElementById('aiResult').value = '';
    // Simulate AI call
    setTimeout(function() {
        var tags = Array.from(document.querySelectorAll('#tagsWrap .tag-item')).map(function(t){ return t.textContent.trim(); }).join(', ');
        document.getElementById('aiResult').value =
            name + ' là sản phẩm cao cấp được thiết kế dành cho những người dùng khắt khe nhất. ' +
            (tags ? 'Nổi bật với ' + tags + '. ' : '') +
            'Được sản xuất từ những vật liệu chất lượng hàng đầu, sản phẩm mang lại trải nghiệm sử dụng vượt trội với hiệu suất ổn định và độ bền cao. ' +
            'Thiết kế tinh tế, nhỏ gọn phù hợp cho cả công việc chuyên nghiệp và sử dụng hàng ngày. ' +
            'Sản phẩm được bảo hành chính hãng 12 tháng, đảm bảo an tâm cho người dùng. ' +
            'Giao hàng toàn quốc, freeship cho đơn hàng từ 150.000₫.';
        btn.disabled = false;
        spinner.style.display = 'none';
    }, 2000);
}

function copyResult() {
    var ta = document.getElementById('aiResult');
    if (!ta.value) return;
    navigator.clipboard.writeText(ta.value).then(function() {
        var btn = event.currentTarget;
        var orig = btn.innerHTML;
        btn.innerHTML = '<i class="bi bi-check-lg"></i> Đã sao chép';
        btn.style.color = '#2E7D32';
        btn.style.borderColor = '#2E7D32';
        setTimeout(function() { btn.innerHTML = orig; btn.style.color = ''; btn.style.borderColor = ''; }, 2000);
    });
}
