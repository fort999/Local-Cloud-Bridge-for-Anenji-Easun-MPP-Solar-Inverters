#!/usr/bin/with-contenv bashio
set -e

mkdir -p /data
INGRESS_PORT="$(bashio::app.ingress_port)"
export INGRESS_PORT
exec python3 -u /app/inverter_bridge.py
