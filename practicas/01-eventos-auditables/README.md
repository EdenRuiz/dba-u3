# 01 · Auditoría de bases de datos y eventos auditables (tema 3.1)

Este módulo es **conceptual**: no requiere ejecutar comandos. Prepara las preguntas que responderás con evidencia en los módulos 02 a 05.

## El caso de la unidad

> **Comercializadora Norte S.A. de C.V.** El RFC de **María García** (`id = 3`) aparece modificado en un reporte de facturación.
> ¿Quién lo cambió? ¿Cuándo y desde dónde? ¿Qué valor tenía?

| | Control de acceso (Unidad 2) | Auditoría (Unidad 3) |
| --- | --- | --- |
| Pregunta | ¿Quién **puede** hacerlo? | ¿Quién **lo hizo**, cuándo, desde dónde? |
| Momento | Antes de la operación | Durante y después |
| Resultado | Permite o niega | Registra, sea o no autorizado |
| Ejemplo | `GRANT UPDATE ON clientes TO app_ventas` | Línea de bitácora con el `UPDATE` |

**Tres ideas que no debes olvidar:** la auditoría **no impide** nada · **no se configura después** (lo que no se registró no se reconstruye) · **registrar no basta** (hay que conservar e interpretar).

## Actividad 1 · Diagnóstico

Responde antes de ejecutar cualquier práctica (las retomarás al final):

1. ¿Por qué el control de acceso de la Unidad 2 no permite responder quién cambió el RFC?
2. ¿Qué tendría que haber existido **antes** del cambio para poder responder?
3. ¿A quién le corresponde decidir cuál es el RFC correcto?

## Eventos auditables

| Tipo | Ejemplo | ¿Por qué se audita? | Dónde lo verás |
| --- | --- | --- | --- |
| Acceso exitoso | Inicio de sesión de `app_ventas` | Quién estuvo dentro y cuándo | 02-08, 05-08 |
| Acceso fallido | Contraseña incorrecta | Intentos no autorizados, fuerza bruta | 02-08, 05-07 |
| Privilegios | `GRANT`, `REVOKE`, `CREATE ROLE` | Quien obtiene privilegios puede hacer lo demás | 02-09, 05-11 |
| Estructura | `ALTER TABLE`, `DROP` | Puede romper la aplicación o borrar datos | 02-09 |
| Datos sensibles | Modificar o leer un RFC | Responsabilidad sobre datos personales | 02-13, 03, 04 |
| Error de autorización | `permission denied` | Alguien intentó lo que no le correspondía | 02-14 |
| Configuración | Apagar el registro | Quien apaga la auditoría actúa sin rastro | 02-04, 05-09 |

> Registrar todo produce volumen, costo y un riesgo nuevo: la bitácora se convierte en otro depósito de datos sensibles.

## Actividad 2 · Clasificación de eventos

Copia la tabla a tu bitácora de trabajo y complétala. Justifica con **seguridad, cumplimiento o responsabilidad**, no con "porque sí".

| # | Evento | ¿Auditable o no prioritario? | Justificación |
| --- | --- | --- | --- |
| 1 | Un usuario consulta su propio perfil | | |
| 2 | Un administrador otorga permisos de escritura a otro usuario | | |
| 3 | Se elimina una columna de una tabla | | |
| 4 | Un usuario lee un registro de nómina que no le corresponde | | |
| 5 | Se reinicia el servicio | | |
| 6 | Un usuario consulta muchos registros en poco tiempo | | |
