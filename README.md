# Unidad 3 · Auditoría, trazabilidad y gobierno práctico de datos

**Gestión de Seguridad y Desempeño de Bases de Datos (DBA)**
Facultad de Informática Culiacán · Universidad Autónoma de Sinaloa

Laboratorio reproducible de la Unidad 3. Con un solo comando levantas:

| Servicio | Imagen | Contenido inicial |
| --- | --- | --- |
| `postgres` | PostgreSQL 16 + paquete `pgaudit` | Base `comercial`, tabla `clientes`, roles `app_ventas` y `soporte_ana` (estado de la Unidad 2), colector de bitácora encendido y **todo lo demás con la configuración por defecto** |
| `mongo` | MongoDB 7 **Community** | Base `comercial`, colección `clientes`, usuarios `admin`, `app_ventas` y `soporte_ana`, autenticación activa |

> **Caso de la unidad:** el RFC de **María García** (`id = 3`) aparece modificado en un reporte de facturación. ¿Quién lo cambió, cuándo, desde dónde y qué valor tenía?

---

## Inicio rápido

Requisitos: Docker Desktop (Windows/macOS) o Docker Engine con el plugin `compose` (Linux), y Git.

```bash
git clone <URL-del-repositorio> dba-u3-auditoria
cd dba-u3-auditoria
docker compose up -d
docker compose ps          # espera a que ambos digan "healthy"
```

La primera vez tarda unos minutos (descarga imágenes y construye la de PostgreSQL con `pgaudit`).

### Abrir las sesiones de trabajo

```bash
# PostgreSQL, sesión de ADMINISTRADOR
docker compose exec postgres psql -U postgres -d comercial

# MongoDB, sesión de ADMINISTRADOR
docker compose exec mongo mongosh "mongodb://admin:Admin_Practica_2026@127.0.0.1:27017/comercial?authSource=admin"
```

### Ejecutar los archivos de práctica

La carpeta `practicas/` está montada dentro de **ambos** contenedores en `/practicas`.

| Tipo | Dónde | Comando |
| --- | --- | --- |
| `.sql` | Dentro de `psql` | `\i /practicas/02-bitacora-postgresql/01-vista-bitacora.sql` |
| `.sh` (PostgreSQL) | Dentro de `psql` | `\! bash /practicas/02-bitacora-postgresql/03-incidente-sin-bitacora.sh` |
| `.sh` (PostgreSQL) | Tu terminal | `docker compose exec postgres bash /practicas/02-bitacora-postgresql/03-incidente-sin-bitacora.sh` |
| `.js` | Dentro de `mongosh` | `load("/practicas/05-mongodb-trazabilidad/01-edicion.js")` |
| `.sh` (MongoDB) | Tu terminal | `docker compose exec mongo bash /practicas/05-mongodb-trazabilidad/02-incidente-sin-perfilado.sh` |

Los comandos funcionan igual en Bash, Zsh y PowerShell. Lo que exportes a `/evidencias` aparece en la carpeta `evidencias/` de tu repositorio.

---

## Interfaz gráfica opcional (pgAdmin)

Las prácticas se hacen con `psql` y `mongosh`. pgAdmin sirve solo para **visualizar** (tablas, JSONB de la auditoría, comentarios del diccionario). No arranca por defecto:

```bash
docker compose --profile gui up -d
```

1. Abre **http://localhost:5050** (no pide usuario: modo escritorio).
2. En el panel izquierdo, grupo **Unidad 3**, ya están los servidores `comercial (postgres)` y `comercial (app_ventas)`.
3. Al abrirlos pide la contraseña: `Postgres_Practica_2026` o `Ventas_Practica_2026` (marca "Save password" si quieres).

Para apagarlo: `docker compose --profile gui stop pgadmin`.

> **Observa la bitácora.** pgAdmin entra por **red** desde otro contenedor, así que pasa por la regla `host all all all scram-sha-256` y aparece como `app=pgAdmin 4 - ...` con una IP de la red de Docker. Además lanza muchas consultas propias: compáralo en el ejercicio del módulo 02.

**Para MongoDB** usa MongoDB Compass (aplicación de escritorio) con esta cadena:
`mongodb://admin:Admin_Practica_2026@127.0.0.1:27018/comercial?authSource=admin`

---

## Mapa de la unidad

Haz los módulos **en orden**: cada uno parte del estado que dejó el anterior.

| Módulo | Tema | Laboratorio | Gestor |
| --- | --- | --- | --- |
| [`00-preparacion`](practicas/00-preparacion/) | El gestor primero, el despliegue después · sesiones y cadena de conexión | — | Ambos |
| [`01-eventos-auditables`](practicas/01-eventos-auditables/) | 3.1 Auditoría: qué es · eventos auditables · Actividades 1 y 2 | — | (conceptual) |
| [`02-bitacora-postgresql`](practicas/02-bitacora-postgresql/) | 3.1–3.2 Bitácoras: configuración, accesos, privilegios, secretos, niveles, exportación y hash | Lab 01 | PostgreSQL |
| [`03-auditoria-del-dato`](practicas/03-auditoria-del-dato/) | 3.1.6–3.2 Tabla de auditoría con disparador · valor antes y después | Lab 01 | PostgreSQL |
| [`04-pgaudit-opcional`](practicas/04-pgaudit-opcional/) | 3.2 Auditoría de objeto: lecturas por columna (**opcional**) | Lab 01 | PostgreSQL |
| [`05-mongodb-trazabilidad`](practicas/05-mongodb-trazabilidad/) | 3.1–3.2 Perfilador, bitácora de `mongod`, correlación, instantáneas de privilegios | Lab 02 | MongoDB |
| [`06-conservacion-interpretacion`](practicas/06-conservacion-interpretacion/) | 3.2 Conservación, cronología, interpretación · Actividad 5 | Lab 03 | PostgreSQL |
| [`07-politicas`](practicas/07-politicas/) | 3.3 Políticas POL-01 a POL-06 · Actividad 6 | Lab 03 | (redacción) |
| [`08-gobierno-datos`](practicas/08-gobierno-datos/) | 3.4 Calidad, responsables, catálogo, diccionario, registro de cambios y conciliación | Lab 03 | PostgreSQL |
| [`09-expediente`](practicas/09-expediente/) | Evidencia oficial: expediente de auditoría interna · Actividad 7 | Lab 03 | Ambos |

¿Te saltaste módulos? `docker compose exec postgres bash /practicas/_atajos/preparar.sh <02|03|04|06|08|09>` deja PostgreSQL en el estado mínimo para empezar en ese módulo.

---

## Credenciales de práctica

> Son contraseñas **de práctica**. En las evidencias se sustituyen por `<REDACTED>`. En producción nunca van en un archivo del repositorio.

| Gestor | Usuario | Contraseña | Privilegios iniciales |
| --- | --- | --- | --- |
| PostgreSQL | `postgres` | `Postgres_Practica_2026` | Superusuario |
| PostgreSQL | `app_ventas` | `Ventas_Practica_2026` | `SELECT, INSERT, UPDATE` en `clientes` |
| PostgreSQL | `soporte_ana` | `Soporte_Practica_2026` | `SELECT, UPDATE` en `clientes` |
| MongoDB | `admin` (base `admin`) | `Admin_Practica_2026` | `root` |
| MongoDB | `app_ventas` (base `comercial`) | `Ventas_Practica_2026` | `readWrite` en `comercial` |
| MongoDB | `soporte_ana` (base `comercial`) | `Soporte_Practica_2026` | `read` en `comercial` |

Desde tu equipo (DBeaver, pgAdmin, Compass) los puertos publicados son **5433** (PostgreSQL) y **27018** (MongoDB), solo en `127.0.0.1`, para no chocar con instalaciones nativas.

---

## Reiniciar, empezar de cero y apagar

| Quiero... | Comando | ¿Pierdo datos y bitácoras? |
| --- | --- | --- |
| Reiniciar un servicio (p. ej. tras `shared_preload_libraries`) | `docker compose restart postgres` | No |
| Apagar | `docker compose stop` | No |
| Ver la salida de los servicios | `docker compose logs postgres` / `docker compose logs mongo` | — |
| **Empezar de cero** | `docker compose down -v && docker compose up -d` | **Sí**: borra los volúmenes |

`docker compose down -v` es, literalmente, el escenario de la pregunta de cierre: *"los servidores se reinstalan cada semana sin conservar sus archivos de bitácora"*.

---

## Estructura del repositorio

```text
dba-u3-auditoria/
├── docker-compose.yml               # PostgreSQL 16 + MongoDB 7 Community
├── docker-compose.perfilador.yml    # Variante: perfilador persistente (práctica 05-13)
├── postgres/
│   ├── Dockerfile                   # postgres:16 + paquete pgaudit (sin cargar)
│   └── initdb/                      # Se ejecuta UNA vez, al crear el volumen
│       ├── 00-servidor.sql          #   logging_collector = on
│       ├── 01-base-comercial.sql    #   tabla clientes + 5 clientes ficticios
│       └── 02-roles-unidad2.sql     #   app_ventas, soporte_ana y sus privilegios
├── mongo/
│   ├── initdb/01-comercial.js       # usuarios + colección clientes
│   └── mongod.conf                  # solo para la variante del perfilador
├── pgadmin/servers.json             # servidores preconfigurados (perfil opcional "gui")
├── practicas/                       # montada en /practicas (solo lectura)
│   ├── 00-preparacion/ … 09-expediente/
│   └── _atajos/preparar.sh
└── evidencias/                      # montada en /evidencias: aquí quedan tus exportaciones
```

---

## Problemas frecuentes

| Síntoma | Causa probable | Solución |
| --- | --- | --- |
| `bash\r: No such file or directory` o `$'\r': command not found` | Git en Windows convirtió los finales de línea a CRLF | El repositorio trae `.gitattributes`; vuelve a clonar, o `git config --global core.autocrlf input` y clona de nuevo |
| `port is already allocated` | Otro servicio usa 5433 o 27018 | Cambia el puerto izquierdo en `docker-compose.yml` (p. ej. `"127.0.0.1:5434:5432"`) |
| Los scripts de inicialización no se ejecutaron | El volumen ya existía | `docker compose down -v && docker compose up -d` |
| `dba.bitacora` no existe | No ejecutaste `02-bitacora-postgresql/01-vista-bitacora.sql` | Ejecútalo, o usa el atajo |
| Entro con contraseña incorrecta | La regla `trust` sigue activa | `02-bitacora-postgresql/07-corregir-pg-hba.sh` |
| PostgreSQL no arranca tras el paso de `pgaudit` | Error en `shared_preload_libraries` | `docker compose logs postgres`; en el peor caso, empezar de cero |
| En Linux no puedo borrar archivos de `evidencias/` | Los creó el contenedor como `root` | `sudo rm ...` o `docker compose exec postgres rm /evidencias/...` |
| pgAdmin no abre en localhost:5050 | No usaste el perfil, o el puerto está ocupado | `docker compose --profile gui up -d`; cambia `5050` en `docker-compose.yml` si hace falta |
| `docker compose logs postgres` casi no muestra nada | Con `logging_collector = on` el servidor escribe en sus **propios** archivos | Es lo esperado: léelos con `dba.bitacora` |

---

## Fuentes

Documentación oficial de PostgreSQL 16 ("Error Reporting and Logging", "ALTER SYSTEM", "Setting Parameters", "Trigger Functions", "System Administration Functions", "pg_hba_file_rules", "COMMENT"), repositorio oficial de pgaudit, MongoDB Manual ("Auditing", "Database Profiler", "Log Messages", "getLog", "Configuration File Options"), NIST SP 800-92 y DAMA-DMBOK. Detalle completo en las láminas de la unidad.
