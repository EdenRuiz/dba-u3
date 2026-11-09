# 09 · Expediente de auditoría interna · Actividad 7 (evidencia oficial de la unidad)

> **Configuración o diseño de auditoría con bitácora interpretada**

## Debe integrar

1. Mecanismo **real** de registro disponible en la edición usada
2. Bitácora capturada
3. Al menos **tres** eventos interpretados
4. Propietario y entrada de catálogo y diccionario

## No se acepta

- Simular una función de auditoría que no existe en la edición usada (p. ej., auditoría nativa en MongoDB Community).
- Una interpretación genérica no ligada a la bitácora entregada.

## Pasos

```bash
# 1. Evidencias de PostgreSQL (E1–E5 + anexos)
docker compose exec postgres bash /practicas/09-expediente/generar-evidencias.sh

# 2. Evidencias de MongoDB (E6)
docker compose exec mongo bash /practicas/05-mongodb-trazabilidad/14-exportar-evidencias.sh

# 3. Copia la plantilla y complétala
cp practicas/09-expediente/EXPEDIENTE.md evidencias/EXPEDIENTE.md
```

| ID | Evidencia técnica | Archivo |
| --- | --- | --- |
| E1 | Configuración de registro vigente (`pg_settings`) | `evidencias/expediente/E1-configuracion-registro.csv` |
| E2 | Privilegios vigentes | `E2-privilegios-vigentes.csv` |
| E3 | Disparador de auditoría habilitado | `E3-disparador-auditoria.csv` |
| E4 | Muestra de la auditoría, **solo metadatos** | `E4-muestra-auditoria-metadatos.csv` |
| E5 | Bitácora exportada con hash, sin contraseñas | `E5-bitacora.log` + `SHA256SUMS` |
| E6 | Evidencias de MongoDB | `evidencias/mongodb/` |

> **Antes de entregar:** revisa que no haya contraseñas (`<REDACTED>`), que los hashes de `SHA256SUMS` coincidan y que el índice de evidencias del expediente los incluya.
