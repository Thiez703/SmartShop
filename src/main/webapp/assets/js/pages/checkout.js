function toggleAddAddr() {
    var form = document.getElementById('addAddrForm');
    form.classList.toggle('show');
}

function submitOrder() {
    var addressId  = document.querySelector('input[name="addressId"]:checked');
    var newFullname = (document.querySelector('input[name="newFullname"]') || {}).value || '';
    var newPhone    = (document.querySelector('input[name="newPhone"]')    || {}).value || '';
    var newProvince = (document.querySelector('input[name="newProvince"]') || {}).value || '';
    var newDistrict = (document.querySelector('input[name="newDistrict"]') || {}).value || '';
    var newDetail   = (document.querySelector('input[name="newDetail"]')   || {}).value || '';

    var hasNewAddr = newFullname.trim() && newPhone.trim() && newProvince.trim()
                     && newDistrict.trim() && newDetail.trim();

    if (!addressId && !hasNewAddr) {
        alert('Vui lòng chọn hoặc nhập đầy đủ địa chỉ giao hàng.');
        return;
    }

    document.getElementById('checkoutForm').submit();
}
// Address selection highlight
document.querySelectorAll('.addr-option').forEach(function(opt) {
    opt.addEventListener('click', function() {
        document.querySelectorAll('.addr-option').forEach(function(o) { o.classList.remove('selected'); });
        this.classList.add('selected');
    });
});
// Payment selection highlight
document.querySelectorAll('.payment-option').forEach(function(opt) {
    opt.addEventListener('click', function() {
        document.querySelectorAll('.payment-option').forEach(function(o) { o.classList.remove('selected'); });
        this.classList.add('selected');
    });
});
