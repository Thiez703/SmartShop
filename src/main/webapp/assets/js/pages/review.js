var currentRating = 0;
var starTexts = ['', 'Rất tệ', 'Không hài lòng', 'Bình thường', 'Hài lòng', 'Rất hài lòng'];

function updateStars(rating, cls) {
    document.querySelectorAll('.star-btn').forEach(function(btn, idx) {
        var icon = btn.querySelector('i');
        if (idx < rating) { btn.classList.add(cls); icon.className = 'bi bi-star-fill'; }
        else { btn.classList.remove(cls); icon.className = 'bi bi-star'; }
    });
}

function setRating(val) {
    currentRating = val;
    document.getElementById('ratingValue').value = val;
    document.querySelectorAll('.star-btn').forEach(function(btn) { btn.classList.remove('active', 'hovered'); });
    updateStars(val, 'active');
    document.getElementById('starText').textContent = starTexts[val];
    document.getElementById('starText').style.color = '#FFA726';
}

function hoverRating(val) {
    document.querySelectorAll('.star-btn').forEach(function(btn) { btn.classList.remove('hovered'); });
    updateStars(val, 'hovered');
    document.getElementById('starText').textContent = starTexts[val];
}

function resetHover() {
    document.querySelectorAll('.star-btn').forEach(function(btn) { btn.classList.remove('hovered'); });
    updateStars(currentRating, 'active');
    document.getElementById('starText').textContent = currentRating ? starTexts[currentRating] : 'Chọn số sao';
    document.getElementById('starText').style.color = currentRating ? '#FFA726' : '';
}

// Char count
document.getElementById('reviewComment').addEventListener('input', function() {
    document.getElementById('charCount').textContent = Math.min(this.value.length, 500);
    if (this.value.length > 500) this.value = this.value.substring(0, 500);
});

// Image preview
function previewImages(input) {
    var grid = document.getElementById('previewGrid');
    var files = Array.from(input.files).slice(0, 5);
    grid.innerHTML = '';
    files.forEach(function(file, idx) {
        var reader = new FileReader();
        reader.onload = function(e) {
            var wrap = document.createElement('div');
            wrap.className = 'preview-item';
            wrap.innerHTML = '<img src="' + e.target.result + '" alt="preview"><button type="button" class="preview-remove" onclick="this.closest(\'.preview-item\').remove()"><i class="bi bi-x"></i></button>';
            grid.appendChild(wrap);
        };
        reader.readAsDataURL(file);
    });
}

function submitReview(e) {
    e.preventDefault();
    if (currentRating === 0) { alert('Vui lòng chọn số sao đánh giá!'); return; }
    var comment = document.getElementById('reviewComment').value.trim();
    if (comment.length < 20) { alert('Nhận xét phải có ít nhất 20 ký tự!'); return; }
    alert('Cảm ơn bạn đã đánh giá sản phẩm!');
}
