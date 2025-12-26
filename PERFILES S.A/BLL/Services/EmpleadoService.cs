using System;
using System.Collections.Generic;
using System.Linq;
using PERFILES_S.A.BLL.Interfaces;
using PERFILES_S.A.BLL.Validators;
using PERFILES_S.A.DAL.Interfaces;
using PERFILES_S.A.DAL.Repositories;
using PERFILES_S.A.Models.DTOs;
using PERFILES_S.A.Models.Entities;

namespace PERFILES_S.A.BLL.Services
{
    /// Servicio de lógica de negocio para Empleados
    public class EmpleadoService : IEmpleadoService
    {
        private readonly IEmpleadoRepository _empleadoRepository;
        private readonly IDepartamentoRepository _departamentoRepository;
        private readonly EmpleadoValidator _validator;

        public EmpleadoService()
        {
            _empleadoRepository = new EmpleadoRepository();
            _departamentoRepository = new DepartamentoRepository();
            _validator = new EmpleadoValidator();
        }

        public EmpleadoDTO ObtenerPorId(int id)
        {
            var empleado = _empleadoRepository.ObtenerPorId(id);
            return empleado != null ? MapearADTO(empleado) : null;
        }

        public IEnumerable<EmpleadoListDTO> ObtenerTodos(int? departamentoId = null, bool? estado = null)
        {
            return ObtenerPorFiltros(departamentoId, estado, null, null);
        }

        public IEnumerable<EmpleadoListDTO> ObtenerPorFiltros(int? departamentoId, bool? estado, DateTime? fechaDesde, DateTime? fechaHasta)
        {
            var empleados = _empleadoRepository.ObtenerPorFiltros(departamentoId, estado, fechaDesde, fechaHasta);
            return empleados.Select(MapearAListDTO);
        }

        public IEnumerable<EmpleadoListDTO> ObtenerPorDepartamento(int departamentoId)
        {
            return ObtenerPorFiltros(departamentoId, null, null, null);
        }

        public int Crear(EmpleadoDTO dto)
        {
            var resultado = _validator.Validar(dto);
            if (!resultado.EsValido)
            {
                throw new Exception(string.Join(", ", resultado.Errores));
            }

            if (_empleadoRepository.ExisteDPI(dto.DPI))
            {
                throw new Exception("El DPI ya está registrado en el sistema");
            }

            var departamento = _departamentoRepository.ObtenerPorId(dto.DepartamentoID);
            if (departamento == null)
            {
                throw new Exception("El departamento seleccionado no existe");
            }
            if (!departamento.Estado)
            {
                throw new Exception("El departamento seleccionado está inactivo");
            }

            var empleado = MapearAEntidad(dto);
            return _empleadoRepository.Insertar(empleado);
        }

        public void Actualizar(int id, EmpleadoDTO dto)
        {
            var resultado = _validator.Validar(dto);
            if (!resultado.EsValido)
            {
                throw new Exception(string.Join(", ", resultado.Errores));
            }

            if (_empleadoRepository.ExisteDPI(dto.DPI, id))
            {
                throw new Exception("El DPI ya está registrado en el sistema");
            }

            var departamento = _departamentoRepository.ObtenerPorId(dto.DepartamentoID);
            if (departamento == null)
            {
                throw new Exception("El departamento seleccionado no existe");
            }
            if (!departamento.Estado)
            {
                throw new Exception("El departamento seleccionado está inactivo");
            }

            var empleado = MapearAEntidad(dto);
            empleado.EmpleadoID = id;
            _empleadoRepository.Actualizar(empleado);
        }

        public void CambiarEstado(int id, bool estado)
        {
            _empleadoRepository.CambiarEstado(id, estado);
        }

        private EmpleadoDTO MapearADTO(Empleado empleado)
        {
            return new EmpleadoDTO
            {
                EmpleadoID = empleado.EmpleadoID,
                Nombres = empleado.Nombres,
                DPI = empleado.DPI,
                FechaNacimiento = empleado.FechaNacimiento,
                Sexo = empleado.Sexo,
                FechaIngreso = empleado.FechaIngreso,
                Direccion = empleado.Direccion,
                NIT = empleado.NIT,
                DepartamentoID = empleado.DepartamentoID,
                DepartamentoNombre = empleado.DepartamentoNombre,
                Estado = empleado.Estado,
                FechaCreacion = empleado.FechaCreacion,
                FechaModificacion = empleado.FechaModificacion
            };
        }

        private EmpleadoListDTO MapearAListDTO(Empleado empleado)
        {
            return new EmpleadoListDTO
            {
                EmpleadoID = empleado.EmpleadoID,
                Nombres = empleado.Nombres,
                DPI = empleado.DPI,
                FechaNacimiento = empleado.FechaNacimiento,
                Edad = empleado.Edad,
                Sexo = empleado.Sexo,
                SexoTexto = empleado.SexoTexto,
                FechaIngreso = empleado.FechaIngreso,
                DiasLaborando = empleado.DiasLaborando,
                TiempoLaborando = empleado.TiempoLaborandoFormateado,
                Direccion = empleado.Direccion,
                NIT = empleado.NIT,
                DepartamentoID = empleado.DepartamentoID,
                DepartamentoNombre = empleado.DepartamentoNombre,
                Estado = empleado.Estado,
                EstadoTexto = empleado.ObtenerEstadoTexto()
            };
        }

        private Empleado MapearAEntidad(EmpleadoDTO dto)
        {
            return new Empleado
            {
                Nombres = dto.Nombres,
                DPI = dto.DPI,
                FechaNacimiento = dto.FechaNacimiento,
                Sexo = dto.Sexo,
                FechaIngreso = dto.FechaIngreso,
                Direccion = dto.Direccion,
                NIT = dto.NIT,
                DepartamentoID = dto.DepartamentoID
            };
        }
    }
}
