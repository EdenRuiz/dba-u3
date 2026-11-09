# 00 · Preparación — el gestor primero, el despliegue después

Un mismo servidor PostgreSQL o MongoDB puede estar instalado de forma nativa, en una máquina virtual, en un contenedor o en la nube. **Las instrucciones del gestor son las mismas**: SQL, `psql`, `mongosh`. Lo único que cambia aquí es *cómo abres la terminal*.

## Dos tipos de sesión

| Sesión | Para qué | Cómo se abre en este laboratorio |
| --- | --- | --- |
| **Administrador** | Configurar el servidor y leer la bitácora | `docker compose exec postgres psql -U postgres -d comercial` |
| **Por red** | Simular a la aplicación y a los usuarios (con contraseña) | `psql "postgresql://app_ventas:...@127.0.0.1/comercial?application_name=app-ventas-web"` |

## La cadena de conexión, pieza por pieza

```text
postgresql://app_ventas:Ventas_Practica_2026@127.0.0.1/comercial?application_name=app-ventas-web
```

| Parte | Significado |
| --- | --- |
| `postgresql://` | Protocolo |
| `app_ventas:Ventas_Practica_2026@` | Usuario (rol) y contraseña |
| `127.0.0.1` | Servidor. Con una dirección IP la conexión viaja por TCP y se evalúan las reglas `host` de `pg_hba.conf` |
| `/comercial` | Base de datos |
| `?application_name=...` | Nombre de la aplicación que verá el servidor (`%a` en la bitácora) |

> En producción la contraseña **no** va en la cadena: viene de `.pgpass` o de un gestor de secretos (Unidad 2).

## Pasos

| # | Archivo | Cómo se ejecuta |
| --- | --- | --- |
| 1 | `01-preguntar-al-motor.sql` | En psql de administrador: `\i /practicas/00-preparacion/01-preguntar-al-motor.sql` |
| 2 | `02-probar-conexiones.sh` | `docker compose exec postgres bash /practicas/00-preparacion/02-probar-conexiones.sh` |
| 3 | `03-probar-mongodb.sh` | `docker compose exec mongo bash /practicas/00-preparacion/03-probar-mongodb.sh` |

**Pregunta:** ¿qué rutas te devolvió `SHOW config_file`? ¿Serían las mismas en una instalación nativa de Linux? ¿Y la consulta?
