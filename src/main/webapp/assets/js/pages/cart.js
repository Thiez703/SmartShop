// ── Select-all checkbox ──────────────────────────────────────────
function toggleAll(masterCb) {
    document.querySelectorAll('.item-check').forEach(function(cb) {
        cb.checked = masterCb.checked;
    });
}

document.querySelectorAll('.item-check').forEach(function(cb) {
    cb.addEventListener('change', function() {
        var all     = document.querySelectorAll('.item-check');
        var checked = document.querySelectorAll('.item-check:checked');
        var master  = document.getElementById('checkAll');
        if (master) master.checked = (all.length === checked.length);
    });
});

// ── Qty +/- buttons ──────────────────────────────────────────────
function changeCartQty(btn, delta) {
    var input = btn.closest('.qty-control').querySelector('.qty-input-sm');
    var val   = parseInt(input.value) + delta;
    if (val < 1)  val = 1;
    if (val > 99) val = 99;
    input.value = val;
    updateItemSubtotal(input);
    debouncedUpdate(input.dataset.itemId, val);
}

// Direct edit in qty input
document.querySelectorAll('.qty-input-sm').forEach(function(input) {
    input.addEventListener('change', function() {
        var val = parseInt(this.value) || 1;
        if (val < 1)  val = 1;
        if (val > 99) val = 99;
        this.value = val;
        updateItemSubtotal(this);
        debouncedUpdate(this.dataset.itemId, val);
    });
});

// ── Subtotal & summary recalc ────────────────────────────────────
function updateItemSubtotal(input) {
    var row   = input.closest('.cart-item');
    var price = parseFloat(row.dataset.price);
    var qty   = parseInt(input.value);
    row.querySelector('.cart-subtotal').textContent = formatVND(price * qty);
    recalcTotal();
}

function recalcTotal() {
    var total = 0;
    var count = 0;
    document.querySelectorAll('.cart-item').forEach(function(row) {
        var price = parseFloat(row.dataset.price);
        var qty   = parseInt(row.querySelector('.qty-input-sm').value);
        total += price * qty;
        count++;
    });

    var subtotalEl    = document.querySelector('.summary-subtotal-val');
    var totalEl       = document.querySelector('.summary-total-val');
    var countEl       = document.querySelector('.count');
    var countLabelEl  = document.querySelector('.summary-count-label');

    if (subtotalEl)   subtotalEl.textContent   = formatVND(total);
    if (totalEl)      totalEl.textContent       = formatVND(total);
    if (countEl)      countEl.textContent       = count;
    if (countLabelEl) countLabelEl.textContent  = 'Tạm tính (' + count + ' sản phẩm)';
}

function formatVND(val) {
    return Math.round(val).toLocaleString('vi-VN') + '₫';
}

// ── Debounced server update ──────────────────────────────────────
var updateTimers = {};
function debouncedUpdate(itemId, qty) {
    clearTimeout(updateTimers[itemId]);
    updateTimers[itemId] = setTimeout(function() {
        sendPost({ action: 'update', cartItemId: itemId, quantity: qty });
    }, 500);
}

// ── Delete item ──────────────────────────────────────────────────
document.querySelectorAll('.btn-delete').forEach(function(btn) {
    btn.addEventListener('click', function() {
        if (!confirm('Xóa sản phẩm khỏi giỏ hàng?')) return;

        var itemId = this.dataset.itemId;
        var row    = this.closest('.cart-item');

        sendPost({ action: 'remove', cartItemId: itemId }).then(function() {
            row.style.transition = 'opacity .2s';
            row.style.opacity    = '0';
            setTimeout(function() {
                row.remove();
                recalcTotal();
                if (document.querySelectorAll('.cart-item').length === 0) {
                    location.reload();
                }
            }, 200);
        });
    });
});

// ── AJAX helper ──────────────────────────────────────────────────
function sendPost(data) {
    var form = new FormData();
    Object.keys(data).forEach(function(k) { form.append(k, data[k]); });
    return fetch(window.location.pathname, { method: 'POST', body: form });
}
