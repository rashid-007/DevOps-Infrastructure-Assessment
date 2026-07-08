#!/bin/bash
set -e
if [ $# -ne 1 ]; then
  echo "Usage: $0 <backup_file.sql>"
  exit 1
fi
BACKUP_FILE="$1"
if [ ! -f "$BACKUP_FILE" ]; then
  echo "Error: the file not found: $BACKUP_FILE"
  exit 1
fi
echo "restoring database from backup file $BACKUP_FILE"
docker exec -i hotel-booking-db psql \
-v ON_ERROR_STOP=1 \
-U postgres \
-d hotel_booking \
< "$BACKUP_FILE"
echo "database restored successfully."