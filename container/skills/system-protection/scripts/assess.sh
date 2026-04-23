#!/bin/bash
# System Protection Assessment — Run before heavy operations
# Usage: bash assess.sh [estimated_ram_gb]

ESTIMATED_RAM=${1:-2}  # Default: estimate 2GB needed

echo "=== SYSTEM PROTECTION ASSESSMENT ==="
echo ""

# 1. Memory
MEM_TOTAL=$(free -m | awk '/Mem:/ {print $2}')
MEM_AVAIL=$(free -m | awk '/Mem:/ {print $7}')
MEM_PCT=$((MEM_AVAIL * 100 / MEM_TOTAL))
echo "RAM: ${MEM_AVAIL}MB available / ${MEM_TOTAL}MB total (${MEM_PCT}% free)"

# 2. CPU
CORES=$(nproc)
LOAD=$(uptime | awk -F'load average:' '{print $2}' | awk -F',' '{print $1}' | tr -d ' ')
echo "CPU: ${CORES} cores, load: ${LOAD}"

# 3. Disk
DISK_AVAIL=$(df -h / | awk 'NR==2 {print $4}')
echo "Disk: ${DISK_AVAIL} available"

# 4. Decision
echo ""
ESTIMATED_MB=$((ESTIMATED_RAM * 1024))
if [ "$MEM_AVAIL" -lt 1024 ]; then
    echo "🛑 STOP — Less than 1GB RAM available. DO NOT launch heavy process."
    echo "   Recommendation: Reduce scope or wait."
    exit 1
elif [ "$MEM_AVAIL" -lt "$ESTIMATED_MB" ]; then
    echo "🔶 WARNING — Available RAM (${MEM_AVAIL}MB) < estimated need (${ESTIMATED_MB}MB)"
    echo "   Recommendation: Use Level 3 containment (cgroup + memory limit)"
    echo "   Command: systemd-run --scope -p MemoryMax=${ESTIMATED_RAM}G nice -n 15 <command>"
    exit 2
elif [ "$MEM_AVAIL" -lt 4096 ]; then
    echo "⚠️  CAUTION — Moderate RAM available. Use containment."
    echo "   Recommendation: nice -n 15 + ulimit -v $((MEM_AVAIL * 800))"
    exit 0
else
    echo "✅ OK — Sufficient resources. Apply nice -n 15 as baseline."
    exit 0
fi
