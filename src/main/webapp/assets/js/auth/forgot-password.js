async function handleForgot(e) {
    e.preventDefault();

    const username = document.getElementById('username').value.trim();
    const email    = document.getElementById('email').value.trim();
    const btn      = document.querySelector('#forgotForm .btn-auth');
    const errorEl  = document.getElementById('formError');
    const form     = document.getElementById('forgotForm');

    errorEl.textContent = '';
    btn.disabled = true;
    btn.innerHTML = '<span class="spinner-border spinner-border-sm me-1"></span>Đang xử lý...';

    try {
        const res = await fetch(form.dataset.url, {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: new URLSearchParams({ username, email }).toString()
        });

        const data = await res.json();

        if (data.success) {
            document.getElementById('formState').classList.add('hide');
            document.getElementById('successState').classList.add('show');
        } else {
            errorEl.textContent = data.message;
        }
    } catch (err) {
        errorEl.textContent = 'Có lỗi xảy ra, vui lòng thử lại.';
    } finally {
        btn.disabled = false;
        btn.innerHTML = '<i class="bi bi-send me-1"></i>Lấy lại mật khẩu';
    }
}
