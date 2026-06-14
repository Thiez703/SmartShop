(function() {
    'use strict';
    var ctx = (document.querySelector('meta[name="ctx"]') || {content: ''}).content;

    window.filterStatus = function(status) {
        var url = new URL(window.location.href);
        if (status) {
            url.searchParams.set('status', status);
        } else {
            url.searchParams.delete('status');
        }
        url.searchParams.delete('page');
        window.location.href = url.toString();
    };

    window.goPage = function(p) {
        var url = new URL(window.location.href);
        url.searchParams.set('page', p);
        window.location.href = url.toString();
    };

    document.addEventListener('DOMContentLoaded', function () {
        document.querySelectorAll('.btn-cancel').forEach(function (btn) {
            btn.addEventListener('click', function () {
                var orderId = this.dataset.orderId;
                var reason = prompt('Nhập lý do hủy đơn hàng #' + orderId + ':');
                if (reason === null) return;
                if (!reason.trim()) {
                    alert('Vui lòng nhập lý do hủy đơn.');
                    return;
                }
                submitOrderAction(orderId, 'cancel', reason.trim());
            });
        });

        document.querySelectorAll('.btn-received').forEach(function (btn) {
            btn.addEventListener('click', function () {
                var orderId = this.dataset.orderId;
                if (!confirm('Xác nhận bạn đã nhận được đơn hàng #' + orderId + '?')) return;
                submitOrderAction(orderId, 'confirm_received', null);
            });
        });

        function submitOrderAction(orderId, action, cancelReason) {
            var form = document.createElement('form');
            form.method = 'POST';
            form.action = ctx + '/orders/detail';

            var params = { orderId: orderId, action: action };
            if (cancelReason) params.cancelReason = cancelReason;

            Object.keys(params).forEach(function (name) {
                var input = document.createElement('input');
                input.type = 'hidden';
                input.name = name;
                input.value = params[name];
                form.appendChild(input);
            });
            document.body.appendChild(form);
            form.submit();
        }
    });
})();