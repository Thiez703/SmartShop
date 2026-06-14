(function() {
    'use strict';
    window.fillEdit = function(btn, catId) {
        document.getElementById('editId').value   = btn.dataset.id;
        document.getElementById('editName').value = btn.dataset.name;
        var descEl = document.getElementById('cat-desc-' + catId);
        document.getElementById('editDesc').value = descEl ? descEl.textContent.trim() : '';
    };
})();