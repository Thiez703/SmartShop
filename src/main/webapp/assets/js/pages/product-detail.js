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

// Intercept "Thêm vào giỏ" form submit — dùng fetch thay vì reload trang
(function () {
    var cartForm = document.querySelector('form[action$="/cart"]');
    if (!cartForm) return;

    cartForm.addEventListener('submit', function (e) {
        e.preventDefault();
        var productId = cartForm.querySelector('[name="productId"]').value;
        var qty = (document.getElementById('qtyInput') || {}).value || '1';

        fetch(cartForm.action, {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'action=add&productId=' + productId + '&quantity=' + qty
        }).then(function () {
            var btn = cartForm.querySelector('.btn-add-to-cart');
            if (btn) {
                var orig = btn.innerHTML;
                btn.innerHTML = '<i class="bi bi-check-lg me-2"></i>Đã thêm vào giỏ';
                btn.disabled = true;
                setTimeout(function () { btn.innerHTML = orig; btn.disabled = false; }, 1500);
            }
            if (typeof refreshCartBadge === 'function') refreshCartBadge();
        });
    });
})();

// "Mua ngay": tạo form ẩn POST /cart?redirect=/checkout → server xử lý rồi redirect thẳng
function buyNow(productId) {
    var cartForm = document.querySelector('form[action$="/cart"]');
    if (!cartForm) return;
    var qty = (document.getElementById('qtyInput') || {}).value || '1';

    var form = document.createElement('form');
    form.method = 'POST';
    form.action = cartForm.getAttribute('action'); // relative URL, giữ context path đúng

    var fields = { action: 'add', productId: productId, quantity: qty, redirect: '/checkout' };
    Object.keys(fields).forEach(function (name) {
        var inp = document.createElement('input');
        inp.type = 'hidden';
        inp.name = name;
        inp.value = fields[name];
        form.appendChild(inp);
    });
    document.body.appendChild(form);
    form.submit();
}
