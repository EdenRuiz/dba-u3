# 06 · Conservación e interpretación de bitácoras (tema 3.2) · Laboratorio 03, parte 1

```text
REGISTRO       →  el evento quedó escrito
CONSERVACIÓN   →  el registro sigue existiendo, íntegro y protegido, cuando se necesita
INTERPRETACIÓN →  alguien puede leerlo y responder preguntas concretas
```

Si falta cualquiera de las tres, **no hay evidencia útil**.

**Requisito:** módulos 02 y 03 (o `bash /practicas/_atajos/preparar.sh 06`).

## Pasos

| # | Archivo | Qué debes observar |
| --- | --- | --- |
| 01 | `01-donde-se-pierde.sql` | Un archivo por arranque, parámetros de rotación, tamaño de la auditoría |
| 02 | `02-cronologia.sql` | Crea `dba.cronologia`: hora, usuario, cliente, **tipo de evento** |
| 03 | `03-interpretar-evento.sql` | `\set tipo 'Acceso fallido'` y luego `\i ...`: todas las líneas de esa sesión |

## Cómo se pierde la evidencia sin que nadie la borre

| Registro | Cómo se pierde | Pruébalo |
| --- | --- | --- |
| Archivo de bitácora de PostgreSQL | Rotación sin conservar, reinstalación | `docker compose down -v` |
| `getLog` de `mongod` | Reinicio; solo 1024 eventos | `05/13-persistencia.sh` |
| Salida estándar del contenedor | Se pierde con el contenedor | `docker compose logs mongo` antes y después de `down` |
| `system.profile` | Se sobrescribe al llenar 1 MB | `05/06-filtro-perfilador.js` |
| Nivel del perfilador | Vuelve a 0 al reiniciar | `05/13-persistencia.sh` |
| Tabla de auditoría | La desactiva quien la administra | `03/07-intentar-borrar-evidencia.sh` |
| Cualquier bitácora | `log_statement = none` durante un periodo | `02/03-incidente-sin-bitacora.sh` |

## Actividad 5 · Interpretación y conservación

1. Con tu bitácora (PostgreSQL o MongoDB), interpreta **al menos cuatro** eventos distintos.
2. Indica qué **prueba** y qué **no prueba** cada uno.
3. Propón cuánto tiempo conservarías ese tipo de bitácora y justifica con **sensibilidad, obligaciones y espacio**.

| # | Línea (resumida) | Tipo | Prueba | No prueba |
| --- | --- | --- | --- | --- |
| 1 | | | | |
| 2 | | | | |
| 3 | | | | |
| 4 | | | | |

| Registro | Sensibilidad | Periodo propuesto (relativo) | Justificación | Dónde se conserva | Al vencer |
| --- | --- | --- | --- | --- | --- |
| Cambios de privilegios y estructura | | | | | |
| Accesos fallidos | | | | | |
| `auditoria.cambios_clientes` | | | | | |
| `system.profile` | | | | | |

> El DBA **no inventa plazos legales**: usa periodos relativos o "a confirmar con el área jurídica". Se evalúa el razonamiento, no el número.
> Un evento que no se registró **no tiene hora**: se declara como **hueco de evidencia**, no se estima.
