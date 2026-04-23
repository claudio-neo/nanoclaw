# Error Patterns Reference

Common error messages and their diagnostic patterns.

## EADDRINUSE

### Full error examples

```
Error: listen EADDRINUSE: address already in use :::3000
```

```
bind: Address already in use
```

### Diagnostic workflow

1. **Identify the port** from error message
2. **Check what's using it**: `lsof -i :PORT`
3. **Determine if it's legitimate** - Is it supposed to be running?
4. **Take action**:
   - If zombie → kill and restart
   - If duplicate → kill duplicate
   - If different service → change port or stop service

### Real example from history

```
# Error in bot.log:
Error: listen EADDRINUSE: address already in use :::8080

# Found with lsof:
node    478300 neo   23u  IPv6 2847291      0t0  TCP *:8080 (LISTEN)  # Manual
node    478349 neo   23u  IPv6 2847315      0t0  TCP *:8080 (LISTEN)  # Systemd

# Cause: Both manual `node bot.js` AND systemd running
# Solution: Kill manual (478300), keep systemd (478349)
```

## Process Self-Termination

### Pattern

Script that monitors/manages a process accidentally kills itself.

### Example

```bash
#!/bin/bash
# File: /home/neo/monitor-lnd.sh

LND_BIN="/home/neo/lnd"  # Variable contains "lnd"

# This kills THIS SCRIPT because "lnd" appears in the script file
if ! pgrep -f lnd; then
    # Never reaches here - script already dead
    $LND_BIN/lnd &
fi
```

### Why it happens

`pgrep -f` (and `pkill -f`) match against the FULL command line:

```
/bin/bash /home/neo/monitor-lnd.sh
```

The script path contains "lnd", so it matches.

### Solutions

1. **Use exact match**: `pkill -x lnd` (only matches process name "lnd")
2. **Match full path**: `pkill -f '/home/neo/lnd/lnd'` (more specific)
3. **Exclude self**: Check PID before killing

## setsid vs nohup

### Why nohup fails in cron

Cron jobs run in short-lived sessions. When the cron job completes, the session ends and kills all child processes - even those started with `nohup`.

### Correct pattern for cron

```bash
# Crontab entry
*/5 * * * * /home/neo/start-service.sh

# start-service.sh
#!/bin/bash
setsid /path/to/service > /dev/null 2>&1 &
```

`setsid` creates a NEW session, making the process independent of the parent.

### Quick comparison

| Method | Creates new session? | Survives parent death? | Use in cron? |
|--------|---------------------|------------------------|--------------|
| `command &` | No | No | ❌ |
| `nohup command &` | No | Sometimes | ⚠️ |
| `setsid command &` | Yes | Yes | ✅ |

## systemd vs Manual Process Management

### Problem pattern

Mixing systemd-managed services with manual start/stop creates conflicts.

### Example

```bash
# Service running via systemd
systemctl start myservice  # PID 1234

# Meanwhile, someone runs manually
/usr/bin/myservice &       # PID 5678

# Result: TWO instances, port conflicts, data corruption
```

### Best practice

**Choose ONE method** and stick to it:

- **systemd**: For production services that should restart on failure
- **Manual**: For development/testing only

**Never mix both** for the same service.
