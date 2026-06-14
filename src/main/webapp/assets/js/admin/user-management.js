(function() {
    'use strict';
    window.openEditModal = function(id, fullname, email, isAdmin) {
        document.getElementById('editUserId').value      = id;
        document.getElementById('editUserFullname').value = fullname;
        document.getElementById('editUserEmail').value    = email;
        document.getElementById('editUserRole').value     = String(isAdmin);
        new bootstrap.Modal(document.getElementById('editUserModal')).show();
    };
})();