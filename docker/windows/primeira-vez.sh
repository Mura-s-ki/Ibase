#!/bin/sh
# Runs once inside an Alpine container, started by iniciar.ps1 on the first
# start on Windows: fills .env with freshly generated secrets.
set -e
apk add --no-cache openssl >/dev/null
sh utils/generate-keys.sh --update-env >/dev/null
sed -i 's/^DASHBOARD_USERNAME=.*/DASHBOARD_USERNAME=ibase/' .env
rm -f .env.old
