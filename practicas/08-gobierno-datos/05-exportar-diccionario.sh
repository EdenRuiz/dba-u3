#!/usr/bin/env bash
# =====================================================================
# 08-gobierno-datos / 05-exportar-diccionario.sh
# Tema 3.4: "Exportar el diccionario a un archivo" (--csv)
# Ejecutar: docker compose exec postgres bash /practicas/08-gobierno-datos/05-exportar-diccionario.sh
# =====================================================================

mkdir -p /evidencias

psql -U postgres -d comercial --csv -c "
SELECT c.column_name AS columna, c.data_type AS tipo, c.character_maximum_length AS longitud,
       c.is_nullable AS acepta_nulos,
       col_description('public.clientes'::regclass, c.ordinal_position) AS descripcion
FROM information_schema.columns c
WHERE c.table_schema = 'public' AND c.table_name = 'clientes'
ORDER BY c.ordinal_position" > /evidencias/diccionario-clientes.csv

psql -U postgres -d comercial --csv -c "SELECT * FROM gobierno.catalogo ORDER BY id_catalogo" \
  > /evidencias/catalogo-comercial.csv

echo "== evidencias/diccionario-clientes.csv =="
cat /evidencias/diccionario-clientes.csv
echo
echo "== evidencias/catalogo-comercial.csv (primeras líneas) =="
head -3 /evidencias/catalogo-comercial.csv
