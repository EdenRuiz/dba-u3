#!/usr/bin/env bash
# =====================================================================
# 02-bitacora-postgresql / 17-hash-detecta-alteracion.sh
# Tema 3.2: "El hash detecta una alteración"
# Requisito: paso 16. Se trabaja sobre una COPIA, el original no se toca.
# Ejecutar: docker compose exec postgres bash /practicas/02-bitacora-postgresql/17-hash-detecta-alteracion.sh
# =====================================================================

cd /evidencias || exit 1
cp bitacora.log bitacora-manipulada.log

echo "== Huella de la copia, antes de manipularla =="
sha256sum bitacora-manipulada.log

echo "== Alguien cambia app_ventas por soporte_ana en UNA línea =="
sed -i '0,/app_ventas/s//soporte_ana/' bitacora-manipulada.log     # en macOS: sed -i '' 's/.../.../' archivo

echo "== Huella después de la manipulación =="
sha256sum bitacora-manipulada.log

echo "== Verificación contra la huella guardada en el paso 16 =="
sed 's/bitacora.log/bitacora-manipulada.log/' bitacora.log.sha256 | sha256sum -c - || true

echo "== Diferencia exacta =="
diff bitacora.log bitacora-manipulada.log
rm -f bitacora-manipulada.log
