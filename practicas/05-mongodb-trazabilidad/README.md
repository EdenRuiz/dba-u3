# 05 · Trazabilidad en MongoDB Community (temas 3.1 y 3.2) · Laboratorio 02

> ⚠️ **La auditoría nativa de MongoDB (`--auditDestination`) es exclusiva de MongoDB Enterprise y Atlas (M10+). No existe en Community**, la edición de este laboratorio.
> Si una pregunta no puede responderse con Community, la respuesta es **"No hay evidencia con esta edición"** y su razón técnica. **No se simula.**

Lo que sí existe en Community: el **Database Profiler** (`system.profile`, diseñado para desempeño) y la **bitácora de `mongod`** (JSON; en memoria los 1024 eventos más recientes, consultables con `getLog`).

## Cómo se ejecutan los archivos

Abre una sesión de administrador y déjala abierta:

```bash
docker compose exec mongo mongosh "mongodb://admin:Admin_Practica_2026@127.0.0.1:27017/comercial?authSource=admin"
```

- Archivos `.js` → dentro de mongosh: `load("/practicas/05-mongodb-trazabilidad/<archivo>.js")`
- Archivos `.sh` → desde **otra** terminal: `docker compose exec mongo bash /practicas/05-mongodb-trazabilidad/<archivo>.sh`

> En `--eval` usa **comillas simples** alrededor del código: con comillas dobles, la terminal interpreta `$set` como una variable vacía.

## Pasos

| # | Archivo | Qué debes observar |
| --- | --- | --- |
| 00 | `00-bitacora.js` | Define `bitacora()` (lo cargan los demás scripts) |
| 01 | `01-edicion.js` | `modules: []` → Community |
| 02 | `02-incidente-sin-perfilado.sh` | `system.profile` vacía; solo la autenticación |
| 03 | `03-activar-perfilador.js` | `setProfilingLevel(2)` devuelve el nivel **anterior** |
| 04 | `04-operaciones-app.sh` | Consulta, actualización, alta y baja de la app |
| 05 | `05-leer-system-profile.js` | `op`, `ns`, `command`, `user`, `client`, `appName`, `ts`. **Sin valor anterior** |
| 06 | `06-filtro-perfilador.js` | Nivel 1 con filtro de escrituras; colección limitada a 1 MB. Repite 04 y 05 |
| 07 | `07-accesos.sh` | Contraseña incorrecta, usuario inexistente, acceso exitoso |
| 08 | `08-bitacora-accesos.js` | `AuthenticationFailed` vs. `UserNotFound` |
| 09 | `09-correlacion-conexion.js` | El cambio del perfilador se liga a un usuario por `ctx` |
| 10 | `10-instantanea-privilegios.js` | Instantánea **antes** |
| 11 | `11-cambio-privilegios.js` | `grantRolesToUser` **no deja rastro** |
| 10 | `10-instantanea-privilegios.js` | Instantánea **después** (ejecútalo otra vez) |
| 12 | `12-comparar-instantaneas.js` | Qué cambió sí; quién y cuándo exactamente, no |
| 13 | `13-persistencia.sh` | Tras reiniciar, el nivel vuelve a 0 (se ejecuta en tu terminal) |
| 14 | `14-exportar-evidencias.sh` | Evidencia E6 en `evidencias/mongodb/` con hash |

## Comparación de los tres escenarios

| Evento | PostgreSQL | MongoDB Community | Enterprise / Atlas |
| --- | --- | --- | --- |
| Acceso exitoso y fallido | Sí | Sí (bitácora) | Documentado |
| Cambio de privilegios | Sí | **No** (solo instantáneas) | Documentado |
| Modificación de datos | Sí | Sí (perfilador) | Documentado |
| Valor anterior | Sí (disparador) | **No** | No lo describe el manual |
| Lectura de datos sensibles | Con `pgaudit` o `all` | Nivel 2, con su costo | Documentado |
| Cambio de configuración | Sí | Sí (`ctx`) | Documentado |

"Documentado" = descrito en el manual oficial de MongoDB, **no practicado** en la materia.
