(function () {
    'use strict';

    window.confirmarDesactivarDepartamento = function () {
        return confirm('¿Está seguro de desactivar este departamento?\n\n' +
            'ADVERTENCIA: Todos los empleados asignados a este departamento ' +
            'también serán desactivados automáticamente.');
    };

    window.confirmarActivarDepartamento = function () {
        return confirm('¿Está seguro de activar este departamento?');
    };

    window.mostrarMensajeExito = function (mensaje) {
        if (typeof toastr !== 'undefined') {
            toastr.success(mensaje);
        } else {
            alert(mensaje);
        }
    };

    window.mostrarMensajeError = function (mensaje) {
        if (typeof toastr !== 'undefined') {
            toastr.error(mensaje);
        } else {
            alert('Error: ' + mensaje);
        }
    };

    $(document).ready(function () {
        if ($.fn.DataTable) {
            $('.tabla-departamentos').DataTable({
                language: {
                    url: '//cdn.datatables.net/plug-ins/1.13.7/i18n/es-ES.json'
                },
                pageLength: 10,
                order: [[1, 'asc']]
            });
        }
    });
})();
