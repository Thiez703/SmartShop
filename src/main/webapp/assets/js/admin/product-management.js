(function() {
    'use strict';
    var CTX = (document.querySelector('meta[name="ctx"]') || {content: ''}).content;

    window.fillEditProduct = function(btn, productId) {
        document.getElementById('editId').value    = btn.dataset.id;
        document.getElementById('editName').value  = btn.dataset.name;
        document.getElementById('editPrice').value = btn.dataset.price;
        document.getElementById('editStock').value = btn.dataset.stock;
        document.getElementById('editActive').checked = (btn.dataset.active === 'true');

        var catSel = document.getElementById('editCategory');
        for (var i = 0; i < catSel.options.length; i++) {
            catSel.options[i].selected = (catSel.options[i].value === btn.dataset.category);
        }

        var pdata = document.getElementById('pdata-' + productId);
        if (pdata) {
            document.getElementById('editDesc').value =
                pdata.querySelector('.p-desc').textContent.trim();
        }

        var editStrip = document.getElementById('editStrip');
        if (editStrip) {
            editStrip.querySelectorAll('.img-preview-item').forEach(function(el) { el.remove(); });
            editStrip._dt          = new DataTransfer();
            editStrip._uploadInput = null;
            var addBtnEdit = editStrip.querySelector('.img-add-btn');
            if (pdata) {
                pdata.querySelectorAll('.p-img').forEach(function(imgEl) {
                    var id  = imgEl.dataset.id;
                    var url = CTX + imgEl.dataset.url;
                    var div = document.createElement('div');
                    div.className = 'img-preview-item';
                    div.innerHTML =
                        '<img src="' + url + '" alt="">' +
                        '<label style="position:absolute;top:-6px;right:-6px;cursor:pointer;" title="Đánh dấu xóa">' +
                        '  <input type="checkbox" name="deleteImages[]" value="' + id + '" class="d-none" onchange="toggleDelImg(this)">' +
                        '  <span class="img-remove"><i class="bi bi-x"></i></span>' +
                        '</label>';
                    editStrip.insertBefore(div, addBtnEdit);
                });
            }
            updateAddBtn(editStrip);
        }
    };

    window.toggleDelImg = function(cb) {
        var item = cb.closest('.img-preview-item');
        if (cb.checked) {
            item.style.opacity = '0.35';
            item.querySelector('img').style.filter = 'grayscale(1)';
        } else {
            item.style.opacity = '1';
            item.querySelector('img').style.filter = '';
        }
    };

    window.previewImgs = function(input, containerId) {
        var strip = document.getElementById(containerId);
        var MAX   = 5;
        if (!strip._dt) strip._dt = new DataTransfer();
        var skipped = 0;
        Array.from(input.files).forEach(function(f) {
            var dup = Array.from(strip._dt.files).some(function(e) {
                return e.name === f.name && e.size === f.size;
            });
            if (dup) return;
            if (strip._dt.files.length < MAX) {
                strip._dt.items.add(f);
            } else {
                skipped++;
            }
        });
        if (skipped > 0) alert('Tối đa ' + MAX + ' ảnh');
        input.files        = strip._dt.files;
        strip._uploadInput = input;
        strip.querySelectorAll('.img-preview-item[data-file-name]').forEach(function(el) { el.remove(); });
        var addBtn = strip.querySelector('.img-add-btn');
        Array.from(strip._dt.files).forEach(function(file) {
            var div              = document.createElement('div');
            div.className        = 'img-preview-item';
            div.dataset.fileName = file.name;
            div.dataset.fileSize = String(file.size);
            div.innerHTML =
                '<img src="" alt="preview">' +
                '<button type="button" class="img-remove"' +
                ' onclick="removeImgItem(this,\'' + containerId + '\')">' +
                '<i class="bi bi-x"></i></button>';
            strip.insertBefore(div, addBtn);
            var reader = new FileReader();
            reader.onload = function(e) { div.querySelector('img').src = e.target.result; };
            reader.readAsDataURL(file);
        });
        updateAddBtn(strip);
    };

    window.removeImgItem = function(btn, containerId) {
        var strip  = document.getElementById(containerId);
        var item   = btn.closest('.img-preview-item');
        var rmName = item.dataset.fileName;
        var rmSize = item.dataset.fileSize;
        if (strip._dt) {
            var newDt = new DataTransfer();
            Array.from(strip._dt.files).forEach(function(f) {
                if (!(f.name === rmName && String(f.size) === rmSize)) newDt.items.add(f);
            });
            strip._dt = newDt;
            if (strip._uploadInput) strip._uploadInput.files = newDt.files;
        }
        item.remove();
        updateAddBtn(strip);
    };

    function updateAddBtn(strip) {
        var btn = strip.querySelector('.img-add-btn');
        if (!btn) return;
        btn.style.display = strip.querySelectorAll('.img-preview-item').length >= 5 ? 'none' : '';
    }

    document.addEventListener('DOMContentLoaded', function() {
        var addModal = document.getElementById('addModal');
        if (addModal) {
            addModal.addEventListener('show.bs.modal', function() {
                var strip = document.getElementById('addPreview');
                if (strip) {
                    strip.querySelectorAll('.img-preview-item').forEach(function(el) { el.remove(); });
                    strip._dt          = new DataTransfer();
                    strip._uploadInput = null;
                    var btn = strip.querySelector('.img-add-btn');
                    if (btn) btn.style.display = '';
                }
            });
        }
    });
})();