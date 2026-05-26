var imgs = [
    'https://placehold.co/500x500/F5F7FA/F37021?text=SP+1',
    'https://placehold.co/500x500/E3F2FD/0066B3?text=SP+2',
    'https://placehold.co/500x500/E8F5E9/2E7D32?text=SP+3',
    'https://placehold.co/500x500/FFF3E0/F37021?text=SP+4'
];
var currentImg = 0;

function setImg(idx, thumbEl) {
    currentImg = idx;
    document.getElementById('mainImg').src = imgs[idx];
    document.querySelectorAll('.gallery-thumb').forEach(function(t) { t.classList.remove('active'); });
    thumbEl.classList.add('active');
}

function changeImg(dir) {
    var next = (currentImg + dir + imgs.length) % imgs.length;
    var thumbs = document.querySelectorAll('.gallery-thumb');
    setImg(next, thumbs[next]);
}

function changeQty(delta) {
    var input = document.getElementById('qtyInput');
    var val = parseInt(input.value) + delta;
    if (val < 1) val = 1;
    if (val > 99) val = 99;
    input.value = val;
}
