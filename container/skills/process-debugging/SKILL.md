---
name: process-debugging
description: Debug common process management errors (EADDRINUSE, pkill issues, port conflicts). Use when encountering port already in use errors, process killing problems, or zombie process issues.
---

# Process Debugging

Common patterns for debugging process management issues learned from real errors.

## EADDRINUSE: Port Already in Use

When you see `EADDRINUSE` or "port already in use" errors:

### Quick diagnostic

```bash
# Find what process is using the port
lsof -i :PORT_NUMBER

# Example: Check port 3000
lsof -i :3000
```

### Common causes

1. **Zombie process** - Previous instance didn't terminate cleanly
2. **Duplicate process** - Multiple instances running unintentionally
3. **Different process** - Another service is using the port

### Solution pattern

```bash
# 1. Identify the process
lsof -i :PORT | grep LISTEN

# 2. Get the PID
PID=$(lsof -t -i :PORT)

# 3. Clean kill (try graceful first)
kill $PID

# 4. If still running, force kill
kill -9 $PID

# 5. Verify port is free
lsof -i :PORT  # Should return nothing
```

### Prevention

- Always use proper shutdown handlers in services
- Check for existing processes before starting new ones
- Use systemd or similar process managers instead of manual nohup

## pkill: Choosing the Right Flag

### The Problem

`pkill -f PATTERN` matches the entire command line, including:
- Arguments
- Environment variables
- Script paths containing the pattern

This can cause **self-termination** when your monitoring script contains the process name.

### Example Failure

```bash
# Script: /home/neo/monitor-caddy.sh
CADDY_BIN="/home/neo/caddy"  # Contains "caddy"

# This kills THE SCRIPT ITSELF because "caddy" is in the script
pkill -9 -f caddy
```

### Solutions

**Option 1: Use pkill -x for exact match**

```bash
# Only kills process named exactly "caddy"
pkill -x caddy
```

**Option 2: Use pgrep + kill with verification**

```bash
# Find PIDs, verify, then kill
pgrep -f caddy | while read pid; do
    # Check it's not current script
    if [ "$pid" != "$$" ]; then
        kill -9 $pid
    fi
done
```

**Option 3: Use full path matching**

```bash
# Match specific binary path
pkill -f '/usr/local/bin/caddy'
```

### Quick reference

| Command | Matches | Use when |
|---------|---------|----------|
| `pkill -x name` | Exact process name only | You know the exact binary name |
| `pkill -f pattern` | Full command line | You need flexible matching (⚠️ dangerous) |
| `pgrep -l pattern` | List matches before killing | You want to verify before acting |

## Cron + nohup Issues

### The Problem

Running `nohup command &` from cron can fail silently because the parent process (cron) terminates and kills children.

### Solution: Use setsid

```bash
# Instead of:
nohup /path/to/script.sh &

# Use:
setsid /path/to/script.sh > /dev/null 2>&1 &
```

`setsid` creates a new session, fully decoupling the process from the parent.

## References

See [error-patterns.md](references/error-patterns.md) for detailed error message patterns and diagnostics.
