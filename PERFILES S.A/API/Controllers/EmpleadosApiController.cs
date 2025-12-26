using System;
using System.Collections.Generic;
using System.Web.Http;
using PERFILES_S.A.BLL.Interfaces;
using PERFILES_S.A.BLL.Services;
using PERFILES_S.A.Models.DTOs;

namespace PERFILES_S.A.API.Controllers
{
    /// API Controller para Empleados
    /// Expone endpoints REST para gestión de empleados
    /// Este controller es consumido por el frontend Web Forms
    [RoutePrefix("api/empleados")]
    public class EmpleadosApiController : ApiController
    {
        private readonly IEmpleadoService _service;

        public EmpleadosApiController()
        {
            _service = new EmpleadoService();
        }

        /// GET api/empleados
        /// Obtiene todos los empleados con filtros opcionales
        [HttpGet]
        [Route("")]
        public IHttpActionResult GetAll(
            [FromUri] int? departamentoId = null,
            [FromUri] bool? estado = null,
            [FromUri] DateTime? fechaDesde = null,
            [FromUri] DateTime? fechaHasta = null)
        {
            try
            {
                var empleados = _service.ObtenerPorFiltros(
                    departamentoId,
                    estado,
                    fechaDesde,
                    fechaHasta);

                return Ok(empleados);
            }
            catch (Exception ex)
            {
                return InternalServerError(ex);
            }
        }

        /// GET api/empleados/{id}
        /// Obtiene un empleado por su ID
        [HttpGet]
        [Route("{id:int}")]
        public IHttpActionResult Get(int id)
        {
            try
            {
                var empleado = _service.ObtenerPorId(id);
                if (empleado == null)
                {
                    return NotFound();
                }

                return Ok(empleado);
            }
            catch (Exception ex)
            {
                return InternalServerError(ex);
            }
        }

        /// POST api/empleados
        /// Crea un nuevo empleado
        [HttpPost]
        [Route("")]
        public IHttpActionResult Create([FromBody] EmpleadoDTO empleado)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return BadRequest(ModelState);
                }

                var id = _service.Crear(empleado);
                var nuevoEmpleado = _service.ObtenerPorId(id);

                return CreatedAtRoute("DefaultApi",
                    new { controller = "EmpleadosApi", id = id },
                    nuevoEmpleado);
            }
            catch (Exception ex)
            {
                return BadRequest(ex.Message);
            }
        }

        /// PUT api/empleados/{id}
        /// Actualiza un empleado existente
        [HttpPut]
        [Route("{id:int}")]
        public IHttpActionResult Update(int id, [FromBody] EmpleadoDTO empleado)
        {
            try
            {
                if (!ModelState.IsValid)
                {
                    return BadRequest(ModelState);
                }

                _service.Actualizar(id, empleado);
                return Ok();
            }
            catch (Exception ex)
            {
                return BadRequest(ex.Message);
            }
        }

        /// DELETE api/empleados/{id}
        /// Desactiva un empleado (no elimina físicamente)
        [HttpDelete]
        [Route("{id:int}")]
        public IHttpActionResult Delete(int id)
        {
            try
            {
                _service.CambiarEstado(id, false);
                return Ok(new { mensaje = "Empleado desactivado exitosamente" });
            }
            catch (Exception ex)
            {
                return InternalServerError(ex);
            }
        }

        /// POST api/empleados/{id}/activar
        /// Activa un empleado previamente desactivado
        [HttpPost]
        [Route("{id:int}/activar")]
        public IHttpActionResult Activar(int id)
        {
            try
            {
                _service.CambiarEstado(id, true);
                return Ok(new { mensaje = "Empleado activado exitosamente" });
            }
            catch (Exception ex)
            {
                return BadRequest(ex.Message);
            }
        }
    }
}
