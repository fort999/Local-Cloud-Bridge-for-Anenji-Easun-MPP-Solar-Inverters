#!/usr/bin/with-contenv bashio
set -e

mkdir -p /data
exec python3 -u /app/inverter_bridge.py
