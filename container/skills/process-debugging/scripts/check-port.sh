#!/bin/bash
# check-port.sh - Diagnose what process is using a port
# Usage: ./check-port.sh PORT

PORT=$1

if [ -z "$PORT" ]; then
    echo "Usage: $0 PORT"
    echo "Example: $0 3000"
    exit 1
fi

echo "=== Port $PORT Diagnostic ==="
echo

# Check if port is in use
if ! lsof -i :$PORT > /dev/null 2>&1; then
    echo "✅ Port $PORT is FREE"
    exit 0
fi

echo "❌ Port $PORT is IN USE"
echo

# Show process details
echo "Process details:"
lsof -i :$PORT

echo
echo "=== Quick Actions ==="
PID=$(lsof -t -i :$PORT | head -1)

if [ -n "$PID" ]; then
    PROCESS_NAME=$(ps -p $PID -o comm= 2>/dev/null)
    PROCESS_CMD=$(ps -p $PID -o args= 2>/dev/null)
    
    echo "PID: $PID"
    echo "Name: $PROCESS_NAME"
    echo "Command: $PROCESS_CMD"
    echo
    echo "To kill this process:"
    echo "  kill $PID          # Graceful"
    echo "  kill -9 $PID       # Force"
fi
