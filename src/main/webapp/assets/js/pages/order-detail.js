(function() {
    'use strict';
    var ctx = (document.querySelector('meta[name="ctx"]') || {content: ''}).content;

    window.submitCancel = function(orderId) {
        var reason = document.getElementById('cancelReason').value.trim();
        if (!reason) {
            alert('Vui lòng nhập lý do hủy đơn.');
            return;
        }
        var form = document.createElement('form');
        form.method = 'POST';
        form.action = ctx + '/orders/detail';
        var fields = { orderId: orderId, action: 'cancel', cancelReason: reason };
        Object.keys(fields).forEach(function(name) {
            var input = document.createElement('input');
            input.type = 'hidden';
            input.name = name;
            input.value = fields[name];
            form.appendChild(input);
        });
        document.body.appendChild(form);
        form.submit();
    };

    document.addEventListener('DOMContentLoaded', function() {
        var btnReceived = document.querySelector('.btn-success-outline');
        if (btnReceived) {
            btnReceived.addEventListener('click', function() {
                var orderId = this.dataset.orderId;
                if (!confirm('Xác nhận bạn đã nhận được hàng?')) return;
                var form = document.createElement('form');
                form.method = 'POST';
                form.action = ctx + '/orders/detail';
                var fields = { orderId: orderId, action: 'confirm_received' };
                Object.keys(fields).forEach(function(name) {
                    var input = document.createElement('input');
                    input.type = 'hidden';
                    input.name = name;
                    input.value = fields[name];
                    form.appendChild(input);
                });
                document.body.appendChild(form);
                form.submit();
            });
        }
    });
})();