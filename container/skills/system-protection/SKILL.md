---
name: system-protection
description: Pre-launch impact assessment for heavy operations. Use BEFORE running any resource-intensive task (ML training, large SQL queries, bulk data processing, video encoding, heavy builds). Evaluate CPU/RAM/disk impact, apply containment strategies (nice, ulimit, cgroups, batching), and prevent server crashes that kill the agent. Trigger words: training, ML, RAND(), bulk, large dataset, 100K+ records, RandomForest, cross-validation, video processing, Valhalla-class operations.
---

# System Protection Skill

**Origin:** Server crashed twice (Valhalla Feb 2026, ML Training Mar 2026) because heavy processes consumed all RAM/CPU, killing the server and the agent with it.

**Rule:** Before launching ANY heavy operation, run the assessment. No exceptions.

## Quick Assessment (30 seconds)

```bash
# 1. Check current system state
free -h | head -2
nproc
uptime
df -h / | tail -1
```

## Decision Matrix

| Available RAM | CPU Load | Action |
|--------------|----------|--------|
| >4GB free | <2.0 load | ✅ Launch normally (with nice) |
| 2-4GB free | <4.0 load | ⚠️ Launch contained (nice + ulimit) |
| 1-2GB free | any | 🔶 Launch heavily contained (cgroup or batch) |
| <1GB free | any | 🛑 DO NOT LAUNCH — reduce scope first |

## Containment Strategies (escalating)

### Level 1: Basic (always apply)
```bash
# Lower priority so agent/server survive
nice -n 15 python3 heavy_script.py

# Set in Python scripts
import os
os.nice(15)
```

### Level 2: Memory-limited
```bash
# Limit to 2GB RAM (adjust based on available)
ulimit -v 2097152  # 2GB in KB
nice -n 15 python3 heavy_script.py

# Or use systemd-run for hard limits
systemd-run --scope -p MemoryMax=2G -p CPUQuota=80% nice -n 15 python3 script.py
```

### Level 3: Heavy containment (for ML training, bulk processing)
```bash
# Create a temporary cgroup slice
echo 'Neo' | sudo -S systemd-run \
  --scope \
  --slice=heavy-work \
  -p MemoryMax=3G \
  -p MemoryHigh=2G \
  -p CPUQuota=150% \
  -p IOWeight=50 \
  nice -n 15 python3 script.py
```

### Level 4: Reduce scope instead of containment
When data is too large, reduce BEFORE launching:

| Problem | Solution |
|---------|----------|
| SQL ORDER BY RAND() on >50K rows | Use `WHERE id >= (SELECT FLOOR(RAND() * MAX(id)) FROM table) LIMIT N` |
| RandomForest/XGBoost on >100K rows | Train on 50K sample, validate on rest |
| Cross-validation 5-fold on >50K | Sample 20K for CV, train final model on full set |
| Loading >500MB JSON into memory | Stream with ijson or process in chunks |
| Bulk INSERT >10K rows | Batch in 1K chunks with sleep between |

## SQL-Specific Protections

```sql
-- NEVER: ORDER BY RAND() on large tables (full table scan + sort)
-- INSTEAD: Sample efficiently
SELECT * FROM big_table
WHERE id >= (SELECT FLOOR(RAND() * (SELECT MAX(id) FROM big_table)))
LIMIT 200000;

-- Or use modulo sampling
SELECT * FROM big_table WHERE id % 3 = 0 LIMIT 200000;
```

## Python ML-Specific Protections

```python
# ALWAYS set n_jobs based on available cores (leave 1-2 for OS/agent)
import os
n_jobs = max(1, os.cpu_count() - 2)

# ALWAYS set memory-friendly params for tree models
model = RandomForestClassifier(
    n_estimators=100,  # Start low, increase if RAM allows
    max_depth=15,       # Prevent memory explosion
    n_jobs=n_jobs,
    max_samples=0.7,    # Subsample to reduce memory
)

# Cross-validation: ALWAYS sample for CV, train final on full
from sklearn.model_selection import cross_val_score
cv_size = min(20000, len(X))
cv_idx = np.random.choice(len(X), cv_size, replace=False)
cv_scores = cross_val_score(model, X[cv_idx], y[cv_idx], cv=5, n_jobs=n_jobs)

# Monitor memory during training
import psutil
def check_memory():
    mem = psutil.virtual_memory()
    if mem.percent > 85:
        raise MemoryError(f"RAM at {mem.percent}% — aborting to protect server")
```

## Pre-Launch Checklist

Before ANY heavy operation, verify:

1. ☐ Checked `free -h` — enough RAM?
2. ☐ Checked `uptime` — load reasonable?
3. ☐ Applied `nice -n 15` at minimum?
4. ☐ No `ORDER BY RAND()` on >50K rows?
5. ☐ ML n_jobs leaves cores for OS?
6. ☐ Dataset reduced if >100K rows for training?
7. ☐ CV uses sampled subset (≤20K)?

## Known Crash Patterns (from incidents)

| Date | Incident | Root Cause | Prevention |
|------|----------|-----------|------------|
| 2026-02 | Valhalla build | Unbounded process consumed all RAM | Memory limits |
| 2026-03-03 | ML Training v2 | ORDER BY RAND() on 260K + RF 200trees × 5-fold CV on 200K | Sample for CV, avoid RAND(), nice |

## Recovery Note

If the server crashes, Daniel has to restart it manually. The agent dies with the server. This skill exists to prevent that scenario entirely.
