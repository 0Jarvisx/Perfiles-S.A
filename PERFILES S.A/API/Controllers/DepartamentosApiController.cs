using System;
using System.Collections.Generic;
using System.Web.Http;
using PERFILES_S.A.BLL.Interfaces;
using PERFILES_S.A.BLL.Services;
using PERFILES_S.A.Models.DTOs;

namespace PERFILES_S.A.API.Controllers
{

    /// API Controller para Departamentos
    /// Expone endpoints REST para gestión de departamentos
    [RoutePrefix("api/departamentos")]
    public class DepartamentosApiController : ApiController
    {
        private readonly IDepartamentoService _service;

        public DepartamentosApiController()
        {
            _service = new DepartamentoService();
        }

        /// GET api/departamentos
        /// Obtiene todos los departamentos (opcionalmente solo activos)
        [HttpGet]
        [Route("")]
        public IHttpActionResult GetAll([FromUri] bool soloActivos = false)
        {
            try
            {
                var departamentos = soloActivos ?
                    _service.ObtenerActivos() :
                    _service.ObtenerTodos();

                return Ok(departamentos);
            }
            catch (Exception ex)
            {
                return InternalServerError(ex);
            }
        }

        /// GET api/departamentos/{id}
        /// Obtiene un departamento por su ID
        [HttpGet]
        [Route("{id:int}")]
        public IHttpActionResult Get(int id)
        {
            try
            {
                var departamento = _service.ObtenerPorId(id);
                if (departamento == null)
                {
                    return NotFound();
                }

                return Ok(departamento);
            }
            catch (Exception ex)
            {
                return InternalServerError(ex);
            }
        }

        /// POST api/departamentos
        /// Crea un nuevo departamento
        [HttpPost]
        [Route("")]
        public IHttpActionResult Create([FromBody] DepartamentoDTO departamento)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return BadRequest(ModelState);
                }

                var id = _service.Crear(departamento);
                var nuevoDepartamento = _service.ObtenerPorId(id);

                return CreatedAtRoute("DefaultApi",
                    new { controller = "DepartamentosApi", id = id },
                    nuevoDepartamento);
            }
            catch (Exception ex)
            {
                return BadRequest(ex.Message);
            }
        }

        /// PUT api/departamentos/{id}
        /// Actualiza un departamento existente
        [HttpPut]
        [Route("{id:int}")]
        public IHttpActionResult Update(int id, [FromBody] DepartamentoDTO departamento)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return BadRequest(ModelState);
                }

                _service.Actualizar(id, departamento);
                return Ok();
            }
            catch (Exception ex)
            {
                return BadRequest(ex.Message);
            }
        }

        /// POST api/departamentos/{id}/cambiar-estado
        /// Activa o desactiva un departamento (con cascada a empleados)
        [HttpPost]
        [Route("{id:int}/cambiar-estado")]
        public IHttpActionResult CambiarEstado(int id, [FromBody] dynamic data)
        {
            try
            {
                bool estado = data.estado;
                _service.CambiarEstado(id, estado);
                return Ok(new { mensaje = "Estado cambiado exitosamente" });
            }
            catch (Exception ex)
            {
                return BadRequest(ex.Message);
            }
        }
    }
}
