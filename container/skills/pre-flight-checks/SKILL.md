# Skill: Pre-Flight Checks

## Trigger
Antes de ejecutar código que depende de:
- Módulos externos o importaciones
- Schemas de base de datos
- Conexiones a servicios externos (Nostr, Lightning, APIs)

## Acción
**SIEMPRE verificar precondiciones antes de ejecutar:**

### 1. ES Module Imports
```bash
# Check package.json first
cat package.json | grep '"type"'
# If "type": "module" → use import
# If no type field → use require()
```

### 2. SQLite Schema
```bash
# Before any query, verify schema exists
sqlite3 database.db ".schema tablename"
# Confirm columns exist before SELECT/INSERT
```

### 3. External Services (Nostr/Lightning/APIs)
```bash
# Verify module paths exist
ls -la path/to/module
# Check client availability
node -e "import('module').then(console.log)"
```

## Ejemplos

### ❌ FALLO: Assumed schema exists
```javascript
const user = db.prepare('SELECT * FROM users WHERE id = ?').get(userId);
// Error: no such table: users
```

### ✅ CORRECTO: Verified first
```bash
$ sqlite3 bot.db ".schema users"
# (empty output) → table doesn't exist!
$ sqlite3 bot.db ".tables"
# See actual tables, adjust query
```

---

### ❌ FALLO: Mixed require/import
```javascript
const crypto = require('crypto'); // Error in type:module
```

### ✅ CORRECTO: Checked package.json first
```bash
$ grep '"type"' package.json
"type": "module"
$ # Use import instead
```

---

### ❌ FALLO: Called NWC without verifying client
```javascript
const nwc = new NWCClient(uri);
// Error: NWCClient is not a constructor
```

### ✅ CORRECTO: Verified module structure
```javascript
import * as NWCModule from './nwc-client.mjs';
console.log(NWCModule); // See actual exports
const { NWCClient } = NWCModule; // Use correct export
```

## Principio
> "Measure twice, cut once" — Verification antes de ejecución evita errores evitables.

## Fuente
Evolucionado de 3 instincts (2026-02-15):
- ES module import errors → confidence 0.85
- SQLite schema errors → confidence 0.90  
- NWC/Nostr wallet connection errors → confidence 0.87

**Confianza promedio:** 0.87
