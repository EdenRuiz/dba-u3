# 04 · pgaudit — auditoría de objeto (práctica avanzada OPCIONAL) · Laboratorio 01, parte 3

Resuelve el límite del módulo 03: **las lecturas**. `pgaudit` registra qué tabla o columna se leyó o escribió.

> `pgaudit` no forma parte de la distribución básica de PostgreSQL. La imagen de este laboratorio ya trae el **paquete** instalado (`postgres/Dockerfile`), pero **cargarlo** es parte de la práctica.

**Requisito:** módulos 02 y 03 (o `bash /practicas/_atajos/preparar.sh 04`).

## Pasos

| # | Archivo | Qué debes observar |
| --- | --- | --- |
| 01 | `01-verificar-disponibilidad.sql` | `ERROR: pgaudit must be loaded via shared_preload_libraries` |
| 02 | `02-cargar-biblioteca.sql` | `pending_restart = t` |
| — | **En tu terminal:** `docker compose restart postgres` y vuelve a abrir psql | Se abre un archivo de bitácora nuevo |
| 03 | `03-configurar-auditoria-objeto.sql` | El rol `auditor_datos` (NOLOGIN) funciona como **filtro** de columnas |
| 04 | `04-generar-eventos.sh` | Lecturas y escrituras con y sin `rfc`/`telefono` |
| 05 | `05-leer-audit.sql` | Líneas `AUDIT: OBJECT,...,READ,SELECT,...` y `SESSION,...,ROLE,GRANT` |

## Advertencias del README oficial de pgaudit

- **Volumen:** puede agotar disco y afectar la latencia. Limita el alcance con auditoría de objeto.
- **Superusuarios:** no pueden auditarse de forma confiable.
- **Usuario:** la línea `AUDIT` no lo incluye; lo aporta `log_line_prefix`.
- **Carga:** sin `shared_preload_libraries` no registra nada.

## Si algo sale mal

Si el servidor no arranca tras el reinicio, revisa `docker compose logs postgres`. Para deshacer: entra con `docker compose exec postgres psql -U postgres -d comercial` y ejecuta `ALTER SYSTEM RESET shared_preload_libraries;` y reinicia. En el peor caso: `docker compose down -v && docker compose up -d` (empiezas de cero).
