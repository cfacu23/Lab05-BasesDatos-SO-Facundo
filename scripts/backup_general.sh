#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ENV_FILE="$PROJECT_DIR/docker/.env"

cd "$PROJECT_DIR"

if [ ! -f "$ENV_FILE" ]; then
  echo "ERROR: No se encontró el archivo docker/.env"
  exit 1
fi

set -a
source "$ENV_FILE"
set +a

TS="$(date +'%Y%m%d_%H%M%S')"
BACKUP_DIR="$PROJECT_DIR/backups/run_$TS"
ARCHIVE_FILE="$PROJECT_DIR/backups/lab05_backup_$TS.tar.gz"

mkdir -p "$BACKUP_DIR"

LOG_FILE="$BACKUP_DIR/backup.log"
exec > >(tee -a "$LOG_FILE") 2>&1

echo "=========================================="
echo " BACKUP GENERAL LABORATORIO 5"
echo " Fecha: $(date)"
echo " Proyecto: $PROJECT_DIR"
echo "=========================================="
echo

echo "[1/6] Verificando contenedores activos..."
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
echo

echo "[2/6] Backup MySQL..."
docker exec mysql-lab mysqldump -uroot -p"${MYSQL_ROOT_PASSWORD}" "${MYSQL_DATABASE}" > "$BACKUP_DIR/mysql_${MYSQL_DATABASE}_$TS.sql"
echo "Backup MySQL generado."

echo

echo "[3/6] Backup PostgreSQL..."
docker exec postgres-lab pg_dump -U "${POSTGRES_USER}" -d "${POSTGRES_DB}" > "$BACKUP_DIR/postgres_${POSTGRES_DB}_$TS.sql"
echo "Backup PostgreSQL generado."

echo

echo "[4/6] Backup MongoDB..."
docker exec mongodb-lab mongodump \
  -u "${MONGO_INITDB_ROOT_USERNAME}" \
  -p "${MONGO_INITDB_ROOT_PASSWORD}" \
  --authenticationDatabase admin \
  --db laboratorio_nosql \
  --archive > "$BACKUP_DIR/mongodb_laboratorio_nosql_$TS.archive"
echo "Backup MongoDB generado."

echo

echo "[5/6] Backup Redis..."
docker exec redis-lab redis-cli -a "${REDIS_PASSWORD}" SAVE
docker cp redis-lab:/data/dump.rdb "$BACKUP_DIR/redis_dump_$TS.rdb" || echo "No se pudo copiar dump.rdb, revisar persistencia de Redis."
echo "Backup Redis generado."

echo

echo "[6/6] Guardando estado de Docker Compose..."
docker compose -f "$PROJECT_DIR/docker/docker-compose.yml" --env-file "$ENV_FILE" ps > "$BACKUP_DIR/docker_compose_status_$TS.txt"
docker stats --no-stream > "$BACKUP_DIR/docker_stats_$TS.txt"
echo "Estado de contenedores guardado."

echo

echo "Comprimiendo backups..."
tar -czf "$ARCHIVE_FILE" -C "$PROJECT_DIR/backups" "run_$TS"

echo
echo "Contenido generado:"
ls -lh "$BACKUP_DIR"

echo
echo "Archivo comprimido final:"
ls -lh "$ARCHIVE_FILE"

echo
echo "Backup general finalizado correctamente."
