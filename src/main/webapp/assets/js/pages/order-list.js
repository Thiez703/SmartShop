document.querySelectorAll('.status-tab').forEach(function(tab) {
    tab.addEventListener('click', function() {
        document.querySelectorAll('.status-tab').forEach(function(t) { t.classList.remove('active'); });
        this.classList.add('active');
    });
});
