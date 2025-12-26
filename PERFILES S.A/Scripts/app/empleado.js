(function () {
    'use strict';

    function calcularEdad(fechaNacimiento) {
        if (!fechaNacimiento) return 0;

        var hoy = new Date();
        var nacimiento = new Date(fechaNacimiento);
        var edad = hoy.getFullYear() - nacimiento.getFullYear();
        var mes = hoy.getMonth() - nacimiento.getMonth();

        if (mes < 0 || (mes === 0 && hoy.getDate() < nacimiento.getDate())) {
            edad--;
        }

        return edad;
    }

    function calcularTiempoLaborando(fechaIngreso) {
        if (!fechaIngreso) return { years: 0, months: 0, days: 0 };

        var hoy = new Date();
        var ingreso = new Date(fechaIngreso);

        var years = hoy.getFullYear() - ingreso.getFullYear();
        var months = hoy.getMonth() - ingreso.getMonth();
        var days = hoy.getDate() - ingreso.getDate();

        if (days < 0) {
            months--;
            var ultimoDiaMesAnterior = new Date(hoy.getFullYear(), hoy.getMonth(), 0).getDate();
            days += ultimoDiaMesAnterior;
        }

        if (months < 0) {
            years--;
            months += 12;
        }

        return { years: years, months: months, days: days };
    }

    function formatearTiempoLaborando(tiempo) {
        return tiempo.years + ' años, ' + tiempo.months + ' meses, ' + tiempo.days + ' días';
    }

    window.actualizarEdad = function (inputFechaNacimiento, spanEdad) {
        var fecha = $(inputFechaNacimiento).val();
        if (fecha) {
            var edad = calcularEdad(fecha);
            $(spanEdad).text(edad + ' años');
        } else {
            $(spanEdad).text('N/A');
        }
    };

    window.actualizarTiempoLaborando = function (inputFechaIngreso, spanTiempo) {
        var fecha = $(inputFechaIngreso).val();
        if (fecha) {
            var tiempo = calcularTiempoLaborando(fecha);
            $(spanTiempo).text(formatearTiempoLaborando(tiempo));
        } else {
            $(spanTiempo).text('N/A');
        }
    };

    $(document).ready(function () {
        $(document).on('change', '#txtFechaNacimiento, input[id$="txtFechaNacimiento"]', function () {
            actualizarEdad(this, '#spanEdad, span[id$="spanEdad"]');
        });

        $(document).on('change', '#txtFechaIngreso, input[id$="txtFechaIngreso"]', function () {
            actualizarTiempoLaborando(this, '#spanTiempoLaborando, span[id$="spanTiempoLaborando"]');
        });

        var fechaNac = $('#txtFechaNacimiento, input[id$="txtFechaNacimiento"]').val();
        if (fechaNac) {
            actualizarEdad('#txtFechaNacimiento, input[id$="txtFechaNacimiento"]',
                '#spanEdad, span[id$="spanEdad"]');
        }

        var fechaIng = $('#txtFechaIngreso, input[id$="txtFechaIngreso"]').val();
        if (fechaIng) {
            actualizarTiempoLaborando('#txtFechaIngreso, input[id$="txtFechaIngreso"]',
                '#spanTiempoLaborando, span[id$="spanTiempoLaborando"]');
        }
    });
})();
