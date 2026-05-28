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
