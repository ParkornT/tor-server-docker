#!/bin/bash
set -e

HOSTNAME_FILE=/var/lib/tor/my_website/hostname
LOG_FILE=/tmp/tor.log

# Start Tor in background
tor -f /etc/tor/torrc 2>&1 | tee "$LOG_FILE" &
TOR_PID=$!

# Wait for hostname file
echo "[tor] Waiting for onion keypair..."
while [ ! -f "$HOSTNAME_FILE" ]; do
  sleep 1
done

# Wait for full bootstrap
echo "[tor] Waiting for Tor to fully bootstrap..."
while ! grep -q "Bootstrapped 100%" "$LOG_FILE" 2>/dev/null; do
  sleep 1
done

sleep 5

ONION=$(cat "$HOSTNAME_FILE")
echo ""
echo "=========================================="
echo "  Onion address ready!"
echo "  $ONION"
echo "=========================================="
echo ""

# Keep process alive
wait $TOR_PID
