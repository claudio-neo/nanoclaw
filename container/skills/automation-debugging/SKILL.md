# Skill: Cron Job Debugging

## Trigger
- Cron jobs failing silently
- "Hook" job errors (python not found, tailscale not found)
- PATH-related failures in automated tasks
- Missing dependencies in cron context
- Environment differences between shell and cron

## Acción

### Diagnostic Protocol
When a cron job fails:

1. **Find the Exact Command**
   ```bash
   grep -i "CRON" /var/log/syslog | tail -20
   # Look for the CMD= portion to see what actually ran
   ```

2. **Check Environment**
   ```bash
   # Cron has limited PATH, usually:
   # PATH=/usr/bin:/bin
   # Missing: /usr/local/bin, ~/.local/bin, etc.
   
   # Test command manually with limited PATH:
   env -i PATH=/usr/bin:/bin /bin/bash -c "your_command"
   ```

3. **Common Failure Modes**
   - **python not found**: Use full path `/usr/bin/python3`
   - **tailscale not found**: Add `/usr/sbin` to PATH or use full path
   - **Node modules**: Specify full paths to node/npm
   - **Environment variables**: Won't exist (no .bashrc/.profile loaded)

4. **Solutions**
   - Use absolute paths in cron commands
   - Set PATH explicitly in crontab header
   - Source environment files if needed: `source /path/to/.env && command`
   - Test with minimal environment before deploying

### Investigation Template
```bash
# 1. What failed?
tail -50 /var/log/syslog | grep "your_job_name"

# 2. What was the actual command?
grep "CMD=" /var/log/syslog | grep "your_job_name"

# 3. Test in minimal environment
env -i PATH=/usr/bin:/bin /bin/bash -c "the_command"

# 4. Fix with full paths or PATH expansion
```

## Ejemplos

**Caso 1: "Hook" job failing (python not found)**
- Pattern: Job "Hook" fails with "python: not found"
- Investigation: `grep "Hook" /var/log/syslog` → CMD shows python without path
- Solution: Change to `/usr/bin/python3` or add PATH=/usr/bin:/bin:/usr/local/bin
- Source: 2026-02-23 (notificado a Junior #370)

**Caso 2: PATH limitado**
- Pattern: Script works in shell, fails in cron
- Cause: Cron PATH=/usr/bin:/bin (no /usr/local, no user paths)
- Solution: Add shebang with full path, or set PATH in crontab
- Prevention: Always test commands with `env -i PATH=/usr/bin:/bin`

**Caso 3: Missing dependencies**
- Pattern: "tailscale not found" in cron context
- Cause: tailscale in /usr/sbin, not in cron's PATH
- Solution: Use `/usr/sbin/tailscale` or expand PATH
- Lesson: System binaries often in /usr/sbin (not in default cron PATH)

## Debugging Checklist

Before deploying a cron job:
- [ ] Test command with minimal PATH: `env -i PATH=/usr/bin:/bin /bin/bash -c "cmd"`
- [ ] Use absolute paths for all binaries
- [ ] Verify dependencies exist in PATH
- [ ] Check /var/log/syslog after first run
- [ ] Document the working command format

## Advanced: Embedding Context Management

**New Pattern (2026-02-24):** Cron jobs en sessionTarget:main queman tokens silenciosamente cada 5min.

### Problem
OpenAI embeddings fail con `context length exceeded` cuando:
- Chunks de texto >2048 tokens (Ollama limit for nomic-embed-text)
- Output grande queda en contexto de sesión principal
- Acumulación de outputs pesados (config.schema 50KB, logs, etc.)

### Solutions

1. **Redirigir outputs grandes a archivos**
   ```bash
   # ❌ Mal: output queda en contexto
   gateway config.schema
   
   # ✅ Bien: redirigir a archivo
   gateway config.schema > /tmp/schema.json && wc -c /tmp/schema.json
   # Luego: grep "lo_que_busco" /tmp/schema.json
   ```

2. **sessionTarget isolation**
   - `sessionTarget:main` = tokens se queman en CADA cron tick
   - `sessionTarget:isolated` = contexto limpio por job
   - **Regla:** jobs que generan output >5KB → isolated

3. **Embeddings chunk size**
   ```python
   # Antes: chunks sin límite → crash en >2048 tokens
   chunks = split_by_newlines(text)
   
   # Después: limitar chunks a 1500 tokens (safety margin)
   from tiktoken import encoding_for_model
   enc = encoding_for_model("text-embedding-ada-002")
   MAX_TOKENS = 1500
   
   def safe_chunk(text):
       tokens = enc.encode(text)
       if len(tokens) > MAX_TOKENS:
           # Split or truncate
           return enc.decode(tokens[:MAX_TOKENS])
       return text
   ```

4. **Pre-compaction checkpoints**
   - Cuando contexto >80% → escribir checkpoint en memory/YYYY-MM-DD.md
   - Incluir TODO el contexto relevante antes de compactar
   - Evita pérdida de detalles en compactaciones

### Detection
```bash
# Check session context size (OpenClaw API)
sessions_list(messageLimit=5)
# Si output muestra tokens altos → investigar qué lo infla
```

## Fuente
Evolucionado de 106 instincts automation (2026-02-23 → 2026-02-24)
- Avg confidence: 0.75
- Category: automation
- Key lessons: 
  - Cron environment ≠ shell environment
  - Embedding limits require chunking strategy
  - sessionTarget isolation = cost optimization
- Critical: `grep CMD /var/log/syslog` shows exact command

## Referencias
- memory/2026-02-23.md: Hook job failures
- memory/2026-02-24.md: Embedding context management
- Conversations: #370 (notificación a Junior sobre /hooks/agent call)
- procedures/context-hygiene.md: Output >5KB protocol
