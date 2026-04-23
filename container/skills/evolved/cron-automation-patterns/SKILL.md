# Skill: Cron Automation Patterns

## Meta
- **Category:** automation
- **Confidence:** 0.75
- **Source:** Evolved from 31 instincts (2026-02-22 to 2026-02-23)
- **Last Updated:** 2026-02-23 21:19 UTC

## Trigger
Apply this skill when:
- Setting up automated tasks (cron jobs, scheduled scripts)
- Debugging cron job failures
- Optimizing automation cadence
- Designing workflow automation

## Patrón Identificado

**Problem:** Cron jobs fail silently due to limited PATH, missing dependencies, or environment differences between interactive shell and cron context.

**Root Cause:** 
- Cron runs with minimal PATH (`/usr/bin:/bin`)
- No access to user's full environment
- Commands assumed to be in PATH fail silently

## Acción

### When Creating Cron Jobs

1. **Use full paths for ALL commands:**
   ```bash
   # ❌ BAD
   * * * * * python script.py
   
   # ✅ GOOD
   * * * * * /usr/bin/python3 /full/path/to/script.py
   ```

2. **Explicitly set environment:**
   ```bash
   # Add to crontab
   PATH=/usr/local/bin:/usr/bin:/bin
   SHELL=/bin/bash
   HOME=/home/user
   ```

3. **Find command paths first:**
   ```bash
   which python3     # → /usr/bin/python3
   which tailscale   # → /usr/bin/tailscale
   which node        # → /usr/bin/node
   ```

### When Debugging Cron Failures

1. **Check syslog for exact command:**
   ```bash
   grep CRON /var/log/syslog | tail -20
   ```

2. **Test command in cron context:**
   ```bash
   # Simulate minimal PATH
   env -i PATH=/usr/bin:/bin SHELL=/bin/bash /path/to/command
   ```

3. **Redirect output to debug:**
   ```bash
   * * * * * /usr/bin/python3 /path/script.py >> /tmp/cron-debug.log 2>&1
   ```

### OpenClaw-Specific Patterns

1. **Cron jobs via OpenClaw use sessionTarget:**
   - `sessionTarget: "main"` → burns tokens silently every run
   - `sessionTarget: "isolated"` → separate session, explicit delivery
   - **Rule:** Use isolated for automation, main only for manual triggers

2. **Model selection in cron payload:**
   ```json
   {
     "kind": "agentTurn",
     "model": "opus",        // Explicit model
     "thinking": "low",      // Reduce cost for routine tasks
     "message": "..."
   }
   ```

3. **Automation cadence patterns:**
   - Nightshift: 02:00 UTC daily (heavy analysis)
   - Memory consolidation: Every 3h (pattern extraction)
   - Twitter tiers: Every 6h (social engagement)
   - Email checks: Every 1h (manufacturer replies)
   - Instinct evolution: Every 6h (skill generation)

## Ejemplos Reales

### Example 1: Hook cron failure (2026-02-23)
**Problem:** Junior's cron job "Hook" failing with "python: not found"

**Diagnosis:**
```bash
# Cron used bare command
python /path/to/script.py

# Should be
/usr/bin/python3 /path/to/script.py
```

**Fix:** Full path to python3 + tailscale binary

---

### Example 2: Nightshift job optimization
**Pattern:** Nightshift runs at 02:00 UTC (isolated session, Opus, thinking:low)

**Why this works:**
- Off-peak hours (low rate limits)
- Isolated = no context pollution
- Opus = complex analysis capability
- thinking:low = cost optimization

---

### Example 3: DCA session leak
**Anti-pattern discovered:**
```json
// ❌ BAD: DCA ticks in sessionTarget:main
{
  "sessionTarget": "main",
  "payload": {"kind": "systemEvent", "text": "Run DCA"}
}
// Every 5min → context filled with DCA noise
```

**Fix:**
```json
// ✅ GOOD: DCA in isolated session
{
  "sessionTarget": "isolated",
  "payload": {"kind": "agentTurn", "message": "Execute DCA tick"}
}
```

## Anti-Patterns to Avoid

1. ❌ Relative paths in cron commands
2. ❌ Assuming user environment variables
3. ❌ No output redirection (silent failures)
4. ❌ Using sessionTarget:main for automation
5. ❌ Missing error handling in cron scripts
6. ❌ No logging/monitoring

## Checklist

Before deploying a cron job:
- [ ] All commands use full paths
- [ ] Environment explicitly set if needed
- [ ] Output redirected to log file
- [ ] Tested in minimal environment (env -i)
- [ ] sessionTarget appropriate (isolated for automation)
- [ ] Model/thinking parameters optimized for task
- [ ] Cadence matches task urgency (not faster than needed)

## Related Skills
- `error-recovery-patterns/` — Handling cron job failures
- `openclaw-security-hardening/` — Securing cron tokens
- `automation-hygiene/` — Best practices for automation

---

**Evolution Note:** This skill consolidated 31 automation instincts, primarily from Twitter tier jobs, email checks, memory consolidation, and nightshift workflows.
