# 03 · Auditoría del dato (temas 3.1.6 y 3.2) · Laboratorio 01, parte 2

La bitácora dice **qué sentencia** se ejecutó, pero no **qué valor se perdió**. Aquí construyes una tabla de auditoría alimentada por un disparador.

| Nivel | Registra | Mecanismo |
| --- | --- | --- |
| Sentencia | El texto SQL | `log_statement` (módulo 02) |
| **Dato** | **Valor antes y después, por registro** | **Disparador + tabla (este módulo)** |
| Objeto | Qué tabla o columna se leyó o escribió | `pgaudit` (módulo 04) |

**Requisito:** módulo 02 completo (o `docker compose exec postgres bash /practicas/_atajos/preparar.sh 03`).

## Pasos

| # | Archivo | Qué debes observar |
| --- | --- | --- |
| 01 | `01-esquema-tabla-auditoria.sql` | Campos `session_user`, `current_user`, `inet_client_addr()`, `JSONB` |
| 02 | `02-funcion-disparador.sql` | `SECURITY DEFINER` y `SET search_path` |
| 03 | `03-asociar-disparador.sql` | `AFTER ... FOR EACH ROW`, `tgenabled = O` |
| 04 | `04-incidente-auditado.sh` | `usuario_sesion = app_ventas` pero `usuario_efectivo = postgres` |
| 05 | `05-que-campo-cambio.sql` | `rfc: GAMA780912XYZ → GAMA780912ZZZ` |
| 06 | `06-altas-y-bajas.sql` | El cliente 6 ya no existe… pero sus datos siguen en la auditoría. Un `UPDATE` sin `WHERE` = 1 línea en bitácora, N filas en auditoría |
| 07 | `07-intentar-borrar-evidencia.sh` | La app no puede; el DBA sí, pero la bitácora lo delata |
| 08 | `08-limite-lecturas.sql` | No existe disparador para `SELECT` |

## Para discutir

- ¿Por qué `app_ventas` puede **provocar** escrituras en `auditoria.cambios_clientes` sin tener privilegio sobre ese esquema?
- ¿Qué pasaría si la función no fijara `search_path`?
- La tabla de auditoría contiene datos personales: ¿quién debería poder leerla? ¿Cuánto tiempo se conserva?
- Ningún mecanismo dentro del servidor protege contra un administrador con control total. ¿Qué haría una organización real?
