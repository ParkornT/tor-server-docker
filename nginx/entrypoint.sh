#!/bin/sh
set -e

HOSTNAME_FILE=/var/lib/tor/my_website/hostname

echo "[nginx] Waiting for onion address..."
while [ ! -f "$HOSTNAME_FILE" ]; do
  sleep 1
done

ONION=$(cat "$HOSTNAME_FILE")
echo "[nginx] Got onion address: $ONION"

# Inject address into HTML
sed -i "s|__ONION_ADDRESS__|$ONION|g" /usr/share/nginx/html/index.html

echo "[nginx] Starting nginx..."
exec nginx -g "daemon off;"
