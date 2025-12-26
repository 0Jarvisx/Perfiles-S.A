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
    /// Servicio de lógica de negocio para Departamentos
    public class DepartamentoService : IDepartamentoService
    {
        private readonly IDepartamentoRepository _repository;
        private readonly DepartamentoValidator _validator;

        public DepartamentoService()
        {
            _repository = new DepartamentoRepository();
            _validator = new DepartamentoValidator();
        }

        public DepartamentoDTO ObtenerPorId(int id)
        {
            var departamento = _repository.ObtenerPorId(id);
            return departamento != null ? MapearADTO(departamento) : null;
        }

        public IEnumerable<DepartamentoDTO> ObtenerTodos()
        {
            var departamentos = _repository.ObtenerTodos();
            return departamentos.Select(MapearADTO);
        }

        public IEnumerable<DepartamentoDTO> ObtenerActivos()
        {
            var departamentos = _repository.ObtenerActivos();
            return departamentos.Select(MapearADTO);
        }

        public int Crear(DepartamentoDTO dto)
        {
            var resultado = _validator.Validar(dto);
            if (!resultado.EsValido)
            {
                throw new Exception(string.Join(", ", resultado.Errores));
            }

            if (_repository.ExisteNombre(dto.Nombre))
            {
                throw new Exception("Ya existe un departamento con ese nombre");
            }

            var departamento = MapearAEntidad(dto);
            return _repository.Insertar(departamento);
        }

        public void Actualizar(int id, DepartamentoDTO dto)
        {
            var resultado = _validator.Validar(dto);
            if (!resultado.EsValido)
            {
                throw new Exception(string.Join(", ", resultado.Errores));
            }

            if (_repository.ExisteNombre(dto.Nombre, id))
            {
                throw new Exception("Ya existe otro departamento con ese nombre");
            }

            var departamento = MapearAEntidad(dto);
            departamento.DepartamentoID = id;
            _repository.Actualizar(departamento);
        }

        public void CambiarEstado(int id, bool estado)
        {
            _repository.CambiarEstado(id, estado);
        }

        private DepartamentoDTO MapearADTO(Departamento departamento)
        {
            return new DepartamentoDTO
            {
                DepartamentoID = departamento.DepartamentoID,
                Nombre = departamento.Nombre,
                Descripcion = departamento.Descripcion,
                Estado = departamento.Estado,
                CantidadEmpleados = departamento.CantidadEmpleados,
                FechaCreacion = departamento.FechaCreacion,
                FechaModificacion = departamento.FechaModificacion
            };
        }

        private Departamento MapearAEntidad(DepartamentoDTO dto)
        {
            return new Departamento
            {
                Nombre = dto.Nombre,
                Descripcion = dto.Descripcion
            };
        }
    }
}
