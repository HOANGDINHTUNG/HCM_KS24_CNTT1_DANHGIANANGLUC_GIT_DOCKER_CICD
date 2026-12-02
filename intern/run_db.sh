#!/bin/sh
set -eu

docker volume create pgdata-csv >/dev/null

if docker container inspect pg-csv >/dev/null 2>&1; then
    docker rm -f pg-csv >/dev/null
fi

docker run -d \
    --name pg-csv \
    --restart unless-stopped \
    -e POSTGRES_DB=baocao \
    -e POSTGRES_USER=baocao \
    -e POSTGRES_PASSWORD=csv2026 \
    -p 5435:5432 \
    --mount type=volume,source=pgdata-csv,target=/var/lib/postgresql/data \
    postgres:15-alpine
