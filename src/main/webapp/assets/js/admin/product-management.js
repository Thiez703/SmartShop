function previewProdImgs(input) {
    var preview = document.getElementById('prodImgPreview');
    preview.innerHTML = '';
    Array.from(input.files).slice(0,5).forEach(function(file) {
        var reader = new FileReader();
        reader.onload = function(e) {
            var item = document.createElement('div');
            item.className = 'img-preview-item';
            item.innerHTML = '<img src="' + e.target.result + '" alt="preview"><button type="button" class="img-remove" onclick="this.closest(\'.img-preview-item\').remove()"><i class="bi bi-x"></i></button>';
            preview.appendChild(item);
        };
        reader.readAsDataURL(file);
    });
}
function simulateAI() {
    var spinner = document.getElementById('aiSpinner');
    var textarea = document.getElementById('descTextarea');
    spinner.style.display = 'inline-block';
    setTimeout(function() {
        spinner.style.display = 'none';
        textarea.value = 'Sản phẩm cao cấp với thiết kế tinh tế, được sản xuất từ những vật liệu chất lượng hàng đầu. Mang lại trải nghiệm sử dụng vượt trội với hiệu suất ổn định và độ bền cao. Phù hợp cho cả công việc chuyên nghiệp và sử dụng hàng ngày. Sản phẩm được bảo hành chính hãng 12 tháng, giao hàng toàn quốc.';
    }, 1800);
}
document.getElementById('activeSwitch').addEventListener('change', function() {
    this.nextElementSibling.textContent = this.checked ? 'Đang bán' : 'Ngừng bán';
});
