(function() {
    'use strict';
    
    // Lưu trữ số sao hiện tại mà người dùng đã chọn
    let currentRating = 0;
    // Đối tượng DataTransfer dùng để chứa và quản lý danh sách các file ảnh
    let selectedFiles = new DataTransfer();
    // Chữ tương ứng với từng mức sao (từ 1 đến 5)
    let starLabels = ['', 'Tệ', 'Không tốt', 'Bình thường', 'Tốt', 'Tuyệt vời'];
    let MAX_IMAGES = 5;

    // 1. Hàm dùng chung để tô màu các ngôi sao
    function renderStars(val, isHover) {
        let starButtons = document.querySelectorAll('.star-btn');
        
        starButtons.forEach(function(btn, index) {
            let icon = btn.querySelector('i');
            // Xóa hết trạng thái cũ
            btn.classList.remove('active', 'hovered');
            
            // Nếu ngôi sao ở vị trí nhỏ hơn số sao yêu cầu -> thì làm cho nó sáng lên
            if (index < val) {
                if (isHover) {
                    btn.classList.add('hovered');
                } else {
                    btn.classList.add('active');
                }
                icon.className = 'bi bi-star-fill'; // Icon sao tô kín
            } else {
                icon.className = 'bi bi-star'; // Icon sao rỗng
            }
        });
    }

    // 2. Gắn sự kiện khi bấm CHỌN số sao
    window.setRating = function(val) {
        currentRating = val;
        // Lưu giá trị sao vào ô input ẩn để gửi lên server
        document.getElementById('ratingValue').value = val;
        // Cập nhật dòng chữ hiển thị (ví dụ: "Tuyệt vời")
        document.getElementById('starText').textContent = starLabels[val];
        // Tô màu các sao cố định
        renderStars(val, false);
    };

    // Sự kiện khi chỉ rê chuột ngang qua (chưa bấm)
    window.hoverRating = function(val) {
        renderStars(val, true);
    };

    // Sự kiện khi bỏ chuột ra ngoài (trở về số sao đã chọn)
    window.resetHover = function() {
        renderStars(currentRating, false);
    };

    // 3. Hàm hiển thị ảnh xem trước lên màn hình
    function renderPreviews() {
        let grid = document.getElementById('previewGrid');
        if (!grid) return;
        
        // Xóa trống danh sách hiện tại để vẽ lại từ đầu
        grid.innerHTML = '';
        
        // Lấy danh sách ảnh từ selectedFiles
        let filesArray = Array.from(selectedFiles.files);
        
        filesArray.forEach(function(file, index) {
            // Tạo một thẻ div chứa ảnh
            let item = document.createElement('div');
            item.className = 'preview-item';
            
            // Dùng URL.createObjectURL để tạo link ảo xem trước ảnh mà không cần tải lên server vội
            let imageUrl = URL.createObjectURL(file);
            
            item.innerHTML = 
                '<img src="' + imageUrl + '" alt="preview">' +
                '<button type="button" class="preview-remove" onclick="removeImage(' + index + ')" title="Xóa">' +
                    '<i class="bi bi-x"></i>' +
                '</button>';
                
            grid.appendChild(item);
        });

        // Nếu đã đủ 5 ảnh thì ẩn nút "Thêm ảnh" đi
        let label = document.querySelector('.upload-btn');
        if (label) {
            if (selectedFiles.items.length >= MAX_IMAGES) {
                label.style.display = 'none';
            } else {
                label.style.display = '';
            }
        }
    }

    // 4. Hàm xử lý khi người dùng chọn thêm ảnh từ máy tính
    window.previewImages = function(input) {
        let filesArray = Array.from(input.files);
        
        filesArray.forEach(function(file) {
            // Chỉ thêm vào nếu chưa vượt quá giới hạn MAX_IMAGES
            if (selectedFiles.items.length < MAX_IMAGES) {
                selectedFiles.items.add(file);
            }
        });
        
        // Xóa giá trị thẻ input để có thể chọn lại đúng file đó nếu muốn
        input.value = '';
        renderPreviews(); // Cập nhật lại giao diện
    };

    // 5. Hàm xóa 1 bức ảnh khỏi danh sách
    window.removeImage = function(index) {
        // Tạo một DataTransfer mới tinh
        let newDt = new DataTransfer();
        let filesArray = Array.from(selectedFiles.files);
        
        // Chép tất cả các file cũ sang, CHỪA LẠI cái file có vị trí (index) cần xóa
        filesArray.forEach(function(file, i) {
            if (i !== index) {
                newDt.items.add(file);
            }
        });
        
        // Cập nhật lại biến toàn cục và vẽ lại giao diện
        selectedFiles = newDt;
        renderPreviews();
    };

    // 6. Hàm hiển thị thông báo lỗi bằng khung màu đỏ
    function showError(msg) {
        let errorBox = document.getElementById('ajaxError');
        if (errorBox) {
            document.getElementById('ajaxErrorMsg').textContent = msg;
            errorBox.style.display = 'flex';
            errorBox.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
        }
    }

    // 7. Chạy khởi tạo sau khi HTML tải xong
    document.addEventListener('DOMContentLoaded', function() {
        let textarea = document.getElementById('reviewComment');
        let charCount = document.getElementById('charCount');
        let form = document.getElementById('reviewForm');
        
        // Cập nhật số chữ đã gõ theo thời gian thực
        if (textarea && charCount) {
            textarea.addEventListener('input', function(event) {
                charCount.textContent = event.target.value.length;
            });
        }

        // Bắt sự kiện Gửi form
        if (form) {
            form.addEventListener('submit', function(event) {
                let ratingInput = document.getElementById('ratingValue');
                let rating = parseInt(ratingInput.value) || 0;
                let comment = '';
                
                if (textarea) {
                    comment = textarea.value.trim();
                }

                // Kiểm tra hợp lệ (Validate)
                if (rating < 1) {
                    event.preventDefault(); // Chặn không cho gửi form
                    showError('Vui lòng chọn số sao đánh giá.');
                    return;
                }
                if (comment.length < 20) {
                    event.preventDefault(); // Chặn không cho gửi form
                    showError('Nhận xét phải có ít nhất 20 ký tự.');
                    return;
                }

                // Nếu hợp lệ, gán danh sách ảnh đã chọn (kể cả rỗng) vào thẻ input file thật để gửi lên server
                let fileInput = document.getElementById('imageUpload');
                if (fileInput) {
                    fileInput.files = selectedFiles.files;
                }
            });
        }
    });
})();

