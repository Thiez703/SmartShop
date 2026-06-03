<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="  hàng — SmartShop" scope="request"/>
<c:set var="extraCss"  value="/assets/css/pages/cart.css" scope="request"/>
<jsp:include page="/WEB-INF/views/common/header.jsp"/>

<c:set var="ctx"       value="${pageContext.request.contextPath}"/>
<c:set var="noImg"     value="${ctx}/assets/images/no-image.svg"/>
<c:set var="itemCount" value="${fn:length(cartItems)}"/>

<main class="page-wrapper">
<div class="container">
    <div class="row g-4">

        <!-- ═══════════════════════════════════════════════════════
             CỘT TRÁI (8/12): danh sách sản phẩm
        ════════════════════════════════════════════════════════════ -->
        <div class="col-lg-8">
            <div class="page-heading">
                <i class="bi bi-cart3"></i> Giỏ hàng
                <span class="count">${itemCount}</span>
            </div>

            <div class="cart-box">
                <c:choose>
                    <c:when test="${not empty cartItems}">

                        <!-- Header select-all -->
                        <div class="cart-header">
                            <label>
                                <input type="checkbox" id="checkAll" onchange="toggleAll(this)">
                                Chọn tất cả (${itemCount} sản phẩm)
                            </label>
                        </div>

                        <c:forEach var="item" items="${cartItems}">
                            <div class="cart-item"
                                 data-cart-item-id="${item.id}"
                                 data-price="${item.product.price}"
                                 id="cart-row-${item.id}">

                                <!-- Checkbox -->
                                <div class="cart-item-check">
                                    <input type="checkbox" class="item-check"
                                           name="selectedItems" value="${item.id}" checked>
                                </div>

                                <!-- Ảnh sản phẩm — dùng getMainImageUrl() -->
                                <div class="cart-img">
                                    <a href="${ctx}/product?id=${item.product.id}">
                                        <img src="${ctx}${item.product.mainImageUrl}"
                                             alt="${item.product.name}"
                                             onerror="this.onerror=null;this.src='${noImg}'">
                                    </a>
                                </div>

                                <!-- Tên + danh mục -->
                                <div class="cart-item-info">
                                    <a href="${ctx}/product?id=${item.product.id}"
                                       class="cart-item-name"
                                       style="text-decoration:none;color:inherit;">
                                        ${item.product.name}
                                    </a>
                                    <div class="cart-item-cat">
                                        <i class="bi bi-tag me-1"></i>
                                        <c:choose>
                                            <c:when test="${not empty item.product.category}">
                                                ${item.product.category.name}
                                            </c:when>
                                            <c:otherwise>Sản phẩm</c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>

                                <!-- Đơn giá -->
                                <div class="cart-unit-price">
                                    <fmt:formatNumber value="${item.product.price}"
                                                      type="number" groupingUsed="true"/>₫
                                </div>

                                <!-- Số lượng +/- -->
                                <div class="qty-control">
                                    <button type="button" class="qty-btn-sm minus"
                                            onclick="changeCartQty(this,-1)" aria-label="Giảm">
                                        <i class="bi bi-dash"></i>
                                    </button>
                                    <input type="number" class="qty-input-sm"
                                           value="${item.quantity}" min="1" max="99"
                                           data-item-id="${item.id}">
                                    <button type="button" class="qty-btn-sm plus"
                                            onclick="changeCartQty(this,1)" aria-label="Tăng">
                                        <i class="bi bi-plus"></i>
                                    </button>
                                </div>

                                <!-- Thành tiền -->
                                <div class="cart-subtotal">
                                    <fmt:formatNumber value="${item.product.price * item.quantity}"
                                                      type="number" groupingUsed="true"/>₫
                                </div>

                                <!-- Nút xóa -->
                                <button type="button" class="btn-delete"
                                        title="Xóa sản phẩm" aria-label="Xóa sản phẩm"
                                        data-item-id="${item.id}">
                                    <i class="bi bi-trash3"></i>
                                </button>
                            </div>
                        </c:forEach>

                    </c:when>

                    <%-- Giỏ trống --%>
                    <c:otherwise>
                        <div class="text-center py-5">
                            <i class="bi bi-cart-x" style="font-size:56px;color:var(--text-muted);"></i>
                            <p class="mt-3 mb-1" style="font-size:16px;font-weight:600;">Giỏ hàng của bạn đang trống</p>
                            <p style="font-size:13px;color:var(--text-muted);">Hãy thêm sản phẩm vào giỏ để tiến hành mua sắm.</p>
                            <a href="${ctx}/products" class="btn btn-primary mt-2"
                               style="border-radius:20px;padding:8px 24px;font-size:14px;font-weight:600;">
                                <i class="bi bi-bag me-1"></i> Mua sắm ngay
                            </a>
                        </div>
                    </c:otherwise>
                </c:choose>

                <div class="cart-footer">
                    <a href="${ctx}/products" class="btn-continue">
                        <i class="bi bi-arrow-left me-1"></i> Tiếp tục mua sắm
                    </a>
                </div>
            </div>
        </div>

        <!-- ═══════════════════════════════════════════════════════
             CỘT PHẢI (4/12): order summary
        ════════════════════════════════════════════════════════════ -->
        <div class="col-lg-4">
            <div class="summary-box">
                <div class="summary-title"><i class="bi bi-receipt me-2"></i>Tóm tắt đơn hàng</div>

                <div class="summary-row">
                    <span class="label summary-count-label">Tạm tính (${itemCount} sản phẩm)</span>
                    <span class="value summary-subtotal-val">
                        <fmt:formatNumber value="${cartTotal}" type="number" groupingUsed="true"/>₫
                    </span>
                </div>
                <div class="summary-row">
                    <span class="label">Phí vận chuyển</span>
                    <span class="value" style="color:#2E7D32;">Miễn phí</span>
                </div>
                <div class="summary-row">
                    <span class="label">Giảm giá</span>
                    <span class="value" style="color:var(--primary);">-0₫</span>
                </div>
                <div class="summary-row total">
                    <span class="label">Tổng cộng</span>
                    <span class="value summary-total-val">
                        <fmt:formatNumber value="${cartTotal}" type="number" groupingUsed="true"/>₫
                    </span>
                </div>

                <button type="button"
                        class="btn-checkout ${empty cartItems ? 'disabled' : ''}"
                        onclick="doCheckout()">
                    <i class="bi bi-credit-card me-2"></i>Tiến hành thanh toán
                </button>
                <div class="secure-note">
                    <i class="bi bi-shield-lock me-1"></i>Thanh toán an toàn &amp; bảo mật
                </div>
            </div>
        </div>

    </div>
</div>
</main>

<script>
var _ctx = '${ctx}';

// ── Select-all checkbox ──────────────────────────────────────────
function toggleAll(masterCb) {
    document.querySelectorAll('.item-check').forEach(function(cb) {
        cb.checked = masterCb.checked;
    });
    recalcTotal();
}
document.querySelectorAll('.item-check').forEach(function(cb) {
    cb.addEventListener('change', function() {
        var all     = document.querySelectorAll('.item-check');
        var checked = document.querySelectorAll('.item-check:checked');
        var master  = document.getElementById('checkAll');
        if (master) master.checked = (all.length === checked.length);
        recalcTotal();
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
        var cb = row.querySelector('input[name="selectedItems"]');
        if (cb && !cb.checked) return; // bỏ qua item chưa tick
        var price = parseFloat(row.dataset.price);
        var qty   = parseInt(row.querySelector('.qty-input-sm').value);
        total += price * qty;
        count++;
    });
    var subtotalEl   = document.querySelector('.summary-subtotal-val');
    var totalEl      = document.querySelector('.summary-total-val');
    var countEl      = document.querySelector('.count');
    var countLabelEl = document.querySelector('.summary-count-label');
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
        sendPost({ action: 'update', cartItemId: itemId, quantity: qty })
            .then(function() { if (typeof refreshCartBadge === 'function') refreshCartBadge(); });
    }, 500);
}

// ── Delete item ──────────────────────────────────────────────────
document.querySelectorAll('.btn-delete').forEach(function(btn) {
    btn.addEventListener('click', function() {
        if (!confirm('Xóa sản phẩm khỏi giỏ hàng?')) return;
        var itemId = this.dataset.itemId;
        var row    = document.getElementById('cart-row-' + itemId);
        sendPost({ action: 'remove', cartItemId: itemId }).then(function() {
            if (typeof refreshCartBadge === 'function') refreshCartBadge();
            if (row) {
                row.style.transition = 'opacity .2s';
                row.style.opacity    = '0';
                setTimeout(function() {
                    row.remove();
                    recalcTotal();
                    if (document.querySelectorAll('.cart-item').length === 0) {
                        location.reload();
                    }
                }, 200);
            }
        });
    });
});

// ── AJAX helper ──────────────────────────────────────────────────
function sendPost(data) {
    var form = new FormData();
    Object.keys(data).forEach(function(k) { form.append(k, data[k]); });
    return fetch(_ctx + '/cart', { method: 'POST', body: form });
}

// ── Checkout: tạo GET form với danh sách selectedItems đã tick ────
function doCheckout() {
    var checked = document.querySelectorAll('input[name="selectedItems"]:checked');
    if (checked.length === 0) {
        alert('Vui lòng chọn ít nhất 1 sản phẩm để thanh toán.');
        return;
    }
    var form = document.createElement('form');
    form.method = 'GET';
    form.action = _ctx + '/checkout';
    checked.forEach(function(cb) {
        var inp = document.createElement('input');
        inp.type  = 'hidden';
        inp.name  = 'selectedItems';
        inp.value = cb.value;
        form.appendChild(inp);
    });
    document.body.appendChild(form);
    form.submit();
}
</script>

<jsp:include page="/WEB-INF/views/common/footer.jsp"/>
