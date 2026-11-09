# 08 · Gobierno práctico de datos (tema 3.4) · Laboratorio 03, parte 3

El gobierno práctico permite responder **"¿de quién es este dato y quién debe autorizar su cambio?"**, la pregunta que nadie pudo responder al inicio de la unidad. Se trabaja la forma mínima operativa de DAMA-DMBOK.

**Requisito:** módulos 02 y 03 (o `bash /practicas/_atajos/preparar.sh 08`).

## Pasos

| # | Archivo | Qué debes observar |
| --- | --- | --- |
| 01 | `01-calidad-datos.sql` | Correo duplicado (1 y 7), RFC inválido (7) y nulo (8) |
| 02 | `02-hallazgos-calidad.sql` | El DBA **detecta y escala**; el propietario **decide** |
| 03 | `03-responsables-y-catalogo.sql` | Propietario técnico (`postgres`) ≠ propietario del dato. Catálogo CAT-01…05 |
| 04 | `04-diccionario.sql` | `COMMENT` + `information_schema.columns` |
| 05 | `05-exportar-diccionario.sh` | `evidencias/diccionario-clientes.csv` y `catalogo-comercial.csv` |
| 06 | `06-registro-cambios.sql` | Folio CAM-2026-014 aprobado; el DBA ejecuta el cambio |
| 07 | `07-conciliacion.sql` | Autorizado / **HALLAZGO** / Por revisar |
| 08 | `08-evidencias-tecnicas.sql` | E1 a E4 del expediente |

## Propietario, custodio y usuario

| Figura | Responsabilidad | En `clientes` |
| --- | --- | --- |
| Propietario (*data owner*) | Decide finalidad, acceso, corrección y eliminación | Gerencia Comercial |
| Custodio (*data custodian*) | Opera y protege según esas decisiones | DBA |
| Usuario | Usa el dato para una finalidad autorizada | Aplicación de ventas, soporte |

## Catálogo vs. diccionario

| Catálogo mínimo | Diccionario operativo |
| --- | --- |
| ¿**Qué** datos existen y **dónde**? Una fila por tabla o colección | ¿**Cómo** está estructurado y **qué significa**? Una fila por columna |
| `gobierno.catalogo` | `COMMENT ON COLUMN` + `information_schema` |

> En MongoDB no hay `COMMENT`: el diccionario de `comercial.clientes` (CAT-04) se documenta en un archivo externo. Agrégalo como anexo a tu expediente.
