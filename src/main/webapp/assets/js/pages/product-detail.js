// Build image list from rendered thumbnails (real product images)
var imgs = Array.from(document.querySelectorAll('.gallery-thumb img')).map(function(img) {
    return img.src;
});
var currentImg = 0;

function setImg(idx, thumbEl) {
    if (imgs.length === 0) return;
    currentImg = idx;
    document.getElementById('mainImg').src = imgs[idx];
    document.querySelectorAll('.gallery-thumb').forEach(function(t) { t.classList.remove('active'); });
    thumbEl.classList.add('active');
}

function changeImg(dir) {
    if (imgs.length === 0) return;
    var next   = (currentImg + dir + imgs.length) % imgs.length;
    var thumbs = document.querySelectorAll('.gallery-thumb');
    setImg(next, thumbs[next]);
}

function changeQty(delta) {
    var input = document.getElementById('qtyInput');
    var val   = parseInt(input.value) + delta;
    if (val < 1) val = 1;
    var max = parseInt(input.max) || 99;
    if (val > max) val = max;
    input.value = val;
}

// Intercept "Thêm vào giỏ" form submit — dùng CartAPI
(function () {
    var cartForm = document.querySelector('form[action$="/cart"]');
    if (!cartForm) return;

    cartForm.addEventListener('submit', function (e) {
        e.preventDefault();
        var productId = cartForm.querySelector('[name="productId"]').value;
        var qty = parseInt((document.getElementById('qtyInput') || {}).value || '1');

        CartAPI.addItem(productId, qty).then(function (r) {
            if (!r || r.redirected) return;
            if (!r.ok) {
                showToast(r.error || 'Không thể thêm vào giỏ hàng', '❌');
                return;
            }
            var btn = cartForm.querySelector('.btn-add-to-cart');
            if (btn) {
                var orig = btn.innerHTML;
                btn.innerHTML = '<i class="bi bi-check-lg me-2"></i>Đã thêm vào giỏ';
                btn.disabled = true;
                setTimeout(function () { btn.innerHTML = orig; btn.disabled = false; }, 1500);
            }
        });
    });
})();

// "Mua ngay": thêm vào giỏ rồi chuyển ngay sang checkout
function buyNow(productId) {
    var qty = parseInt((document.getElementById('qtyInput') || {}).value || '1');
    CartAPI.buyNow(productId, qty);
}
