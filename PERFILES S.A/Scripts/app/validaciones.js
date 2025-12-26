(function () {
    'use strict';

    window.validarDPI = function (dpi) {
        var regex = /^\d{13}$/;
        return regex.test(dpi);
    };

    window.validarNIT = function (nit) {
        if (!nit) return true;
        var regex = /^\d{8}-\d$/;
        return regex.test(nit);
    };

    window.validarFechaNoFutura = function (fecha) {
        var fechaIngresada = new Date(fecha);
        var hoy = new Date();
        hoy.setHours(0, 0, 0, 0);
        fechaIngresada.setHours(0, 0, 0, 0);
        return fechaIngresada <= hoy;
    };

    window.validarEdadMinima = function (fechaNacimiento) {
        var hoy = new Date();
        var nacimiento = new Date(fechaNacimiento);
        var edad = hoy.getFullYear() - nacimiento.getFullYear();
        var mes = hoy.getMonth() - nacimiento.getMonth();

        if (mes < 0 || (mes === 0 && hoy.getDate() < nacimiento.getDate())) {
            edad--;
        }

        return edad >= 18;
    };

    window.ValidarDPICustom = function (source, args) {
        args.IsValid = validarDPI(args.Value);
    };

    window.ValidarNITCustom = function (source, args) {
        args.IsValid = validarNIT(args.Value);
    };

    window.ValidarEdadMinimaCustom = function (source, args) {
        args.IsValid = validarEdadMinima(args.Value);
    };

    window.ValidarFechaNoFuturaCustom = function (source, args) {
        args.IsValid = validarFechaNoFutura(args.Value);
    };

    $(document).ready(function () {
        $(document).on('input', '#txtDPI, input[id$="txtDPI"]', function () {
            this.value = this.value.replace(/\D/g, '').substring(0, 13);
        });

        $(document).on('input', '#txtNIT, input[id$="txtNIT"]', function () {
            var valor = this.value.replace(/\D/g, '');
            if (valor.length > 8) {
                this.value = valor.substring(0, 8) + '-' + valor.substring(8, 9);
            } else {
                this.value = valor;
            }
        });

        $(document).on('blur', 'input[required], textarea[required], select[required]', function () {
            var $input = $(this);
            if (!$input.val()) {
                $input.addClass('input-error');
            } else {
                $input.removeClass('input-error');
            }
        });
    });
})();
