# evidencias/

Carpeta montada en `/evidencias` dentro de ambos contenedores. Aquí aparecen:

| Archivo / carpeta | Lo genera |
| --- | --- |
| `bitacora.log`, `bitacora.log.sha256` | `02-bitacora-postgresql/16-exportar-bitacora.sh` |
| `diccionario-clientes.csv`, `catalogo-comercial.csv` | `08-gobierno-datos/05-exportar-diccionario.sh` |
| `expediente/` (E1–E5 + anexos + `SHA256SUMS`) | `09-expediente/generar-evidencias.sh` |
| `mongodb/` (E6 + `SHA256SUMS`) | `05-mongodb-trazabilidad/14-exportar-evidencias.sh` |

> La bitácora y la auditoría **contienen datos personales** (ficticios en este laboratorio). Revisa antes de compartir: contraseñas como `<REDACTED>`, solo metadatos de la auditoría.
