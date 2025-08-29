#!/bin/bash

# Signal handler for graceful shutdown
cleanup() {
    echo "Container stopping - running awg-quick down awg0..."
    awg-quick down awg0 || true
    echo "Cleanup completed"
    exit 0
}

# Trap SIGTERM (docker stop) and SIGINT (Ctrl+C)
trap cleanup SIGTERM SIGINT

# Start the WireGuard interface
echo "Starting WireGuard interface..."
awg-quick up awg0

if [ $? -ne 0 ]; then
    echo "Failed to start awg0 interface"
    exit 1
fi

echo "WireGuard interface started successfully"
echo "Container running - use 'docker stop' to shutdown gracefully"

# Keep container running and handle signals properly
while true; do
    sleep 1 &
    wait $!  # Wait for background process, allowing signal handling
done
