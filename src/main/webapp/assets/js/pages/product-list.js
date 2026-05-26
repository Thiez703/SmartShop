// Star filter toggle
document.querySelectorAll('.star-option').forEach(function(opt) {
    opt.addEventListener('click', function() {
        opt.closest('.star-filter').querySelectorAll('.star-option').forEach(o => o.classList.remove('active'));
        this.classList.add('active');
    });
});
