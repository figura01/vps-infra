#!/usr/bin/env bash

set -e

cd /srv/vps-infra

git pull --ff-only

docker compose pull portfolio
docker compose up -d --force-recreate portfolio

docker image prune -f

docker compose ps portfolio
