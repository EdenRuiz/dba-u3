# 07 · Políticas prácticas de datos (tema 3.3) · Laboratorio 03, parte 2

| Política | Procedimiento |
| --- | --- |
| Regla de decisión: **qué** debe hacerse, **quién** decide y **cómo se demuestra** | Pasos técnicos para cumplirla (Unidad V) |
| "Se respalda diariamente y el custodio verifica cada mes que el respaldo puede restaurarse." | "Ejecutar el comando de respaldo a las 2:00." |

## Actividad 6

1. Redacta **POL-01 a POL-05** en la carpeta `politicas/` usando la plantilla de cada archivo. **POL-06** ya está resuelta como ejemplo.
2. Cada **Evidencia** nombra un registro concreto del laboratorio, o indica que hoy no existe.
3. POL-02 y POL-04 son reglas de decisión: escribe _"El procedimiento técnico se definirá en la Unidad V"_.
4. Revisa que no se contradigan.

| Archivo | Debe responder |
| --- | --- |
| `POL-01-acceso.md` | ¿Quién solicita, quién aprueba, cada cuánto se revisa? |
| `POL-02-respaldo.md` | ¿Qué se respalda, con qué frecuencia, quién verifica que sirve? |
| `POL-03-retencion.md` | ¿Cuánto se conservan datos y bitácoras? ¿Qué pasa al vencer? |
| `POL-04-restauracion.md` | ¿Quién autoriza, quién ejecuta y en qué condiciones? |
| `POL-05-datos-sensibles.md` | ¿Quién accede, con qué justificación, cómo se registra? |
| `POL-06-cambios-produccion.md` | **Ejemplo completo** |

## Verificable o no verificable

| ✅ Verificable | ❌ No verificable |
| --- | --- |
| "Todo cambio de privilegios en producción requiere una solicitud aprobada por el propietario del dato. El DBA concilia mensualmente la bitácora de `GRANT` y `REVOKE` con las solicitudes aprobadas." | "Los accesos deben otorgarse con cuidado." |

## Coherencia entre políticas

Contradicción típica: POL-03 dice "eliminar los datos de clientes dados de baja a los 30 días"; POL-05 dice "conservar la auditoría completa durante un año". La auditoría **conserva** al cliente borrado (práctica 03-06). La resolución es explícita: qué conserva la auditoría, cuánto, con qué acceso y quién lo aprueba.
