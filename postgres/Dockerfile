# PostgreSQL 16 + paquete pgaudit
#
# pgaudit NO forma parte de la distribución básica de PostgreSQL.
# Aquí solo se INSTALA el paquete. Cargarlo (shared_preload_libraries)
# y crear la extensión es parte de la práctica 04.
FROM postgres:16

RUN apt-get update \
 && apt-get install -y --no-install-recommends postgresql-16-pgaudit \
 && rm -rf /var/lib/apt/lists/*
