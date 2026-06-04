function toggleAddAddr() {
    var form = document.getElementById('addAddrForm');
    form.classList.toggle('show');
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
