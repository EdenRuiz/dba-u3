# 02 · Bitácoras en PostgreSQL (temas 3.1 y 3.2) · Laboratorio 01, parte 1

Partes de un servidor con la **configuración por defecto**, que no registra quién se conecta ni qué ejecuta. Paso a paso lo configurarás para producir cada tipo de evento auditable y aprenderás a leer las líneas campo por campo.

## Cómo se ejecutan los archivos

Abre una sesión de administrador y déjala abierta:

```bash
docker compose exec postgres psql -U postgres -d comercial
```

- Archivos `.sql` → dentro de psql: `\i /practicas/02-bitacora-postgresql/<archivo>.sql`
- Archivos `.sh` → dentro de psql: `\! bash /practicas/02-bitacora-postgresql/<archivo>.sh`
  (o desde tu terminal: `docker compose exec postgres bash /practicas/02-bitacora-postgresql/<archivo>.sh`)

## Pasos (en orden)

| # | Archivo | Lámina / idea | Qué debes observar |
| --- | --- | --- | --- |
| 01 | `01-vista-bitacora.sql` | El servidor administra su bitácora | `pg_current_logfile()`, vistas `dba.bitacora` y `dba.bitacora_historica` |
| 02 | `02-configuracion-por-defecto.sql` | Configuración por defecto | Todo en `off` / `none` |
| 03 | `03-incidente-sin-bitacora.sh` | El incidente sin bitácora | `(0 rows)`: no hay evidencia |
| 04 | `04-activar-registro.sql` | `ALTER SYSTEM` + `pg_reload_conf()` | Se registra el nuevo estado, **no** el `ALTER SYSTEM` |
| 05 | `05-prioridad-configuracion.sql` | Prioridad de la configuración | Columna `source` (experimento opcional con `-c`) |
| 06 | `06-reglas-autenticacion.sql` | Reglas `trust` | Entras con contraseña **incorrecta** |
| 07 | `07-corregir-pg-hba.sh` | Hardening (Unidad 2) | Línea 119 pasa a `scram-sha-256` |
| 08 | `08-accesos.sh` | Accesos en la bitácora | `FATAL` + `DETAIL: Role ... does not exist` |
| 09 | `09-privilegios-y-estructura.sql` | Privilegios y estructura | `GRANT`, `REVOKE`, `ALTER TABLE` con usuario y hora |
| 10 | `10-secretos-en-bitacora.sql` | La bitácora filtra secretos | Contraseña en texto claro; prueba `\password` |
| 11 | `11-ddl-no-registra-update.sh` | `ddl` no registra el `UPDATE` | Solo conexión y desconexión |
| 12 | `12-nivel-mod.sql` | Niveles de `log_statement` | Ahora sí aparece el `ALTER SYSTEM` |
| 13 | `13-update-con-mod.sh` | Con `mod` | Quién, cuándo, desde dónde, app y sentencia |
| 14 | `14-errores-autorizacion.sh` | Errores de autorización | `ERROR` + `STATEMENT` |
| 15 | `15-pg-stat-activity.sh` | Bitácora vs. `pg_stat_activity` | El PID relaciona ambas fuentes |
| 16 | `16-exportar-bitacora.sh` | Exportar y proteger | `evidencias/bitacora.log` + SHA-256, sin contraseñas |
| 17 | `17-hash-detecta-alteracion.sh` | El hash detecta la alteración | `FAILED` |
| 18 | `18-opcional-ruido-pgadmin.sql` | *Opcional:* no todo merece registrarse | Cuántas sentencias genera pgAdmin con `log_statement = 'all'` |

## Leer una línea campo por campo

```text
2026-10-25 22:50:00.334 UTC [91] user=app_ventas db=comercial app=[unknown] client=127.0.0.1 FATAL:  password authentication failed
```

| Parte | Responde |
| --- | --- |
| `%m` fecha y hora | ¿Cuándo? |
| `%p` `[91]` | ¿Qué proceso? Agrupa las líneas de una sesión |
| `%u` / `%d` | ¿Con qué rol y en qué base? |
| `%a` | ¿Qué aplicación? (`[unknown]` si falla antes de declararla) |
| `%h` | ¿Desde dónde? (`[local]` = socket local) |
| Mensaje | ¿Qué ocurrió? |

## Recargar o reiniciar

| Parámetro | Cambia con |
| --- | --- |
| `log_statement`, `log_line_prefix` | `SELECT pg_reload_conf();` |
| `log_connections`, `log_disconnections` | Recarga, pero solo afecta a sesiones **nuevas** |
| `logging_collector`, `shared_preload_libraries` | Reinicio (`docker compose restart postgres`) |

La columna `pending_restart` de `pg_settings` te lo dice sin memorizar la tabla.
