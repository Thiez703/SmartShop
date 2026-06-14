(function() {
    'use strict';
    var ctx = (document.querySelector('meta[name="ctx"]') || {content: ''}).content;
    var currentRating = 0;
    var starLabels = ['', 'Tệ', 'Không tốt', 'Bình thường', 'Tốt', 'Tuyệt vời'];
    var selectedFiles = new DataTransfer();
    var MAX_IMAGES = 5;

    window.setRating = function(val) {
        currentRating = val;
        document.getElementById('ratingValue').value = val;
        document.getElementById('starText').textContent = starLabels[val];
        renderStars(val, false);
    };

    window.hoverRating = function(val) {
        renderStars(val, true);
    };

    window.resetHover = function() {
        renderStars(currentRating, false);
    };

    function renderStars(val, isHover) {
        document.querySelectorAll('.star-btn').forEach(function(btn, idx) {
            var icon = btn.querySelector('i');
            btn.classList.remove('active', 'hovered');
            if (idx < val) {
                btn.classList.add(isHover ? 'hovered' : 'active');
                icon.className = 'bi bi-star-fill';
            } else {
                icon.className = 'bi bi-star';
            }
        });
    }

    window.previewImages = function(input) {
        Array.from(input.files).forEach(function(file) {
            if (selectedFiles.items.length < MAX_IMAGES) {
                selectedFiles.items.add(file);
            }
        });
        input.value = '';
        renderPreviews();
    };

    function renderPreviews() {
        var grid = document.getElementById('previewGrid');
        if (!grid) return;
        grid.innerHTML = '';
        Array.from(selectedFiles.files).forEach(function(file, idx) {
            var reader = new FileReader();
            reader.onload = function(e) {
                var item = document.createElement('div');
                item.className = 'preview-item';
                item.innerHTML =
                    '<img src="' + e.target.result + '" alt="preview">' +
                    '<button type="button" class="preview-remove" onclick="removeImage(' + idx + ')" title="Xóa">' +
                    '<i class="bi bi-x"></i></button>';
                grid.appendChild(item);
            };
            reader.readAsDataURL(file);
        });
        var label = document.querySelector('.upload-btn');
        if (label) {
            label.style.display = selectedFiles.items.length >= MAX_IMAGES ? 'none' : '';
        }
    }

    window.removeImage = function(idx) {
        var newDt = new DataTransfer();
        Array.from(selectedFiles.files).forEach(function(file, i) {
            if (i !== idx) newDt.items.add(file);
        });
        selectedFiles = newDt;
        renderPreviews();
    };

    window.submitReview = function() {
        var rating  = parseInt(document.getElementById('ratingValue').value);
        var comment = document.getElementById('reviewComment').value.trim();

        if (rating < 1) {
            showError('Vui lòng chọn số sao đánh giá.');
            return;
        }
        if (comment.length < 20) {
            showError('Nhận xét phải có ít nhất 20 ký tự.');
            return;
        }

        hideError();

        var btn = document.getElementById('btnSubmit');
        btn.disabled = true;
        btn.innerHTML = '<span class="spinner-border spinner-border-sm me-2"></span>Đang gửi...';

        var fd = new FormData();
        fd.append('productId', document.querySelector('[name="productId"]').value);
        fd.append('orderId',   document.querySelector('[name="orderId"]').value);
        fd.append('rating',    rating);
        fd.append('comment',   document.getElementById('reviewComment').value);
        Array.from(selectedFiles.files).forEach(function(file) {
            fd.append('images', file);
        });

        fetch(ctx + '/review', { method: 'POST', body: fd })
            .then(function(res) { return res.text(); })
            .then(function(text) {
                if (text.trim() === 'OK') {
                    document.getElementById('reviewForm').style.display = 'none';
                    document.getElementById('successState').style.display = 'block';
                } else {
                    var msg = text.startsWith('ERROR:')
                        ? text.substring(6).trim()
                        : 'Có lỗi xảy ra, vui lòng thử lại.';
                    showError(msg);
                    btn.disabled = false;
                    btn.innerHTML = '<i class="bi bi-send me-1"></i>Gửi đánh giá';
                }
            })
            .catch(function() {
                showError('Mất kết nối, vui lòng kiểm tra mạng và thử lại.');
                btn.disabled = false;
                btn.innerHTML = '<i class="bi bi-send me-1"></i>Gửi đánh giá';
            });
    };

    function showError(msg) {
        var el = document.getElementById('ajaxError');
        if (!el) return;
        document.getElementById('ajaxErrorMsg').textContent = msg;
        el.style.display = 'flex';
        el.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
    }

    function hideError() {
        var el = document.getElementById('ajaxError');
        if (el) el.style.display = 'none';
    }

    document.addEventListener('DOMContentLoaded', function() {
        var textarea = document.getElementById('reviewComment');
        var charCount = document.getElementById('charCount');
        if (textarea && charCount) {
            textarea.addEventListener('input', function() {
                charCount.textContent = this.value.length;
            });
        }
    });
})();