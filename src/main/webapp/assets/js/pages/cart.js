function toggleAll(masterCb) {
    document.querySelectorAll('.item-check').forEach(function(cb) { cb.checked = masterCb.checked; });
}
document.querySelectorAll('.item-check').forEach(function(cb) {
    cb.addEventListener('change', function() {
        var all = document.querySelectorAll('.item-check');
        var checked = document.querySelectorAll('.item-check:checked');
        document.getElementById('checkAll').checked = (all.length === checked.length);
    });
});
function changeCartQty(btn, delta) {
    var input = btn.closest('.qty-control').querySelector('.qty-input-sm');
    var val = parseInt(input.value) + delta;
    if (val < 1) val = 1;
    if (val > 99) val = 99;
    input.value = val;
}
// Delete item
document.querySelectorAll('.btn-delete').forEach(function(btn) {
    btn.addEventListener('click', function() {
        if (confirm('Xóa sản phẩm khỏi giỏ hàng?')) {
            this.closest('.cart-item').style.opacity = '0';
            setTimeout(() => this.closest('.cart-item').remove(), 200);
        }
    });
});
