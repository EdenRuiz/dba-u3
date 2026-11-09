#!/usr/bin/env bash
# =====================================================================
# _atajos/preparar.sh  —  "me salté módulos y quiero empezar en el N"
#
# Deja el servidor PostgreSQL en el estado mínimo que necesita el módulo N
# (sin mostrar las salidas). Es idempotente: puedes ejecutarlo varias veces.
#
#   docker compose exec postgres bash /practicas/_atajos/preparar.sh 03
#
# Módulos: 02 03 04 06 08 09   (05 es MongoDB y no necesita preparación)
# Recomendado: hacer los módulos EN ORDEN. Esto es solo un atajo.
# =====================================================================

N="${1:-}"
P=/practicas
q() { psql -U postgres -d comercial -X -q -v ON_ERROR_STOP=0 "$@" >/dev/null 2>&1; }

case "$N" in
  02|03|04|06|08|09) ;;
  *) echo "Uso: bash /practicas/_atajos/preparar.sh <02|03|04|06|08|09>"; exit 1 ;;
esac

echo "Preparando el estado para el módulo $N..."

# Base para todo: vistas de bitácora
q -f $P/02-bitacora-postgresql/01-vista-bitacora.sql

if [[ "$N" > "02" ]]; then
  q -f $P/02-bitacora-postgresql/04-activar-registro.sql
  bash $P/02-bitacora-postgresql/07-corregir-pg-hba.sh >/dev/null 2>&1
  q -f $P/02-bitacora-postgresql/09-privilegios-y-estructura.sql
  q -f $P/02-bitacora-postgresql/12-nivel-mod.sql
fi

if [[ "$N" > "03" ]]; then
  q -f $P/03-auditoria-del-dato/01-esquema-tabla-auditoria.sql
  q -f $P/03-auditoria-del-dato/02-funcion-disparador.sql
  # El disparador solo se crea si no existe (no se pierde nada)
  q -c "DO \$\$ BEGIN IF NOT EXISTS (SELECT 1 FROM pg_trigger WHERE tgname='trg_auditoria_clientes') THEN
          CREATE TRIGGER trg_auditoria_clientes AFTER INSERT OR UPDATE OR DELETE ON clientes
          FOR EACH ROW EXECUTE FUNCTION auditoria.registrar_cambio_cliente(); END IF; END \$\$"
fi

if [[ "$N" > "06" ]]; then
  q -f $P/06-conservacion-interpretacion/02-cronologia.sql
fi

if [[ "$N" > "08" ]]; then
  q -f $P/08-gobierno-datos/02-hallazgos-calidad.sql
  q -f $P/08-gobierno-datos/03-responsables-y-catalogo.sql
  q -f $P/08-gobierno-datos/06-registro-cambios.sql
fi

echo "Listo. Estado actual:"
psql -U postgres -d comercial -X -c "
SELECT current_setting('log_statement') AS log_statement,
       EXISTS (SELECT 1 FROM pg_views WHERE schemaname='dba' AND viewname='bitacora') AS vista_bitacora,
       EXISTS (SELECT 1 FROM pg_trigger WHERE tgname='trg_auditoria_clientes')       AS disparador,
       EXISTS (SELECT 1 FROM pg_namespace WHERE nspname='gobierno')                 AS esquema_gobierno"
echo "Nota: el módulo 04 (pgaudit) necesita un reinicio: sigue sus pasos 02 y 03 a mano."
