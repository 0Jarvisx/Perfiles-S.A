var PerfilesAPI = (function () {
    'use strict';

    var baseURL = '/api';

    function handleError(xhr, status, error) {
        console.error('Error API:', status, error);
        var mensaje = 'Error en la operación';

        if (xhr.responseJSON && xhr.responseJSON.message) {
            mensaje = xhr.responseJSON.message;
        } else if (xhr.responseJSON && xhr.responseJSON.Message) {
            mensaje = xhr.responseJSON.Message;
        } else if (xhr.responseText) {
            try {
                var response = JSON.parse(xhr.responseText);
                mensaje = response.Message || response.message || xhr.responseText;
            } catch (e) {
                mensaje = xhr.responseText;
            }
        }

        return mensaje;
    }

    return {
        empleados: {
            obtenerTodos: function (filtros) {
                return $.ajax({
                    url: baseURL + '/empleados',
                    type: 'GET',
                    data: filtros || {},
                    dataType: 'json'
                });
            },

            obtenerPorId: function (id) {
                return $.ajax({
                    url: baseURL + '/empleados/' + id,
                    type: 'GET',
                    dataType: 'json'
                });
            },

            crear: function (empleado) {
                return $.ajax({
                    url: baseURL + '/empleados',
                    type: 'POST',
                    contentType: 'application/json',
                    data: JSON.stringify(empleado),
                    dataType: 'json'
                });
            },

            actualizar: function (id, empleado) {
                return $.ajax({
                    url: baseURL + '/empleados/' + id,
                    type: 'PUT',
                    contentType: 'application/json',
                    data: JSON.stringify(empleado)
                });
            },

            eliminar: function (id) {
                return $.ajax({
                    url: baseURL + '/empleados/' + id,
                    type: 'DELETE'
                });
            },

            activar: function (id) {
                return $.ajax({
                    url: baseURL + '/empleados/' + id + '/activar',
                    type: 'POST'
                });
            }
        },

        departamentos: {
            obtenerActivos: function () {
                return $.ajax({
                    url: baseURL + '/departamentos',
                    type: 'GET',
                    data: { soloActivos: true },
                    dataType: 'json'
                });
            },

            obtenerTodos: function () {
                return $.ajax({
                    url: baseURL + '/departamentos',
                    type: 'GET',
                    data: { soloActivos: false },
                    dataType: 'json'
                });
            },

            obtenerPorId: function (id) {
                return $.ajax({
                    url: baseURL + '/departamentos/' + id,
                    type: 'GET',
                    dataType: 'json'
                });
            },

            crear: function (departamento) {
                return $.ajax({
                    url: baseURL + '/departamentos',
                    type: 'POST',
                    contentType: 'application/json',
                    data: JSON.stringify(departamento),
                    dataType: 'json'
                });
            },

            actualizar: function (id, departamento) {
                return $.ajax({
                    url: baseURL + '/departamentos/' + id,
                    type: 'PUT',
                    contentType: 'application/json',
                    data: JSON.stringify(departamento)
                });
            },

            cambiarEstado: function (id, estado) {
                return $.ajax({
                    url: baseURL + '/departamentos/' + id + '/cambiar-estado',
                    type: 'POST',
                    contentType: 'application/json',
                    data: JSON.stringify({ estado: estado })
                });
            }
        },

        handleError: handleError
    };
})();
