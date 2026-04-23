# Skill: tool-usage

## Trigger
Cuando se detecta patrón: **L402 end-to-end test: lnget + aperture + pay-only macaroon + mock server successful**

## Acción
L402 monetization viable: aperture configured locally (insecure mode), 10 sat test paid, token caching working. Next: systemd service for SELLING services
For production deployments: 1) Test locally, 2) Commit to GitHub, 3) Pull on production server. Never edit files directly on prod. Ensures audit trail + rollback capability.
When working with NK CAN data, verify field availability first. Missing fields likely need NavKonzept configuration changes, not ETL fixes
For VRP with heterogeneous starts (each truck begins at different location), use `starts` and `ends` arrays in RoutingIndexManager. Single depot assumption breaks optimization when fleet is distributed.

## Ejemplos (4 instincts)
```
L402 monetization viable: aperture configured locally (insecure mode), 10 sat test paid, token caching working. Next: systemd service for SELLING services
For production deployments: 1) Test locally, 2) Commit to GitHub, 3) Pull on production server. Never edit files directly on prod. Ensures audit trail + rollback capability.
When working with NK CAN data, verify field availability first. Missing fields likely need NavKonzept configuration changes, not ETL fixes
```

## Estadísticas
- **Instincts procesados:** 4
- **Confianza promedio:** 0.78
- **Patrón dominante:** L402 end-to-end test: lnget + aperture + pay-only macaroon + mock server successful (1 menciones)

## Fuente
Evolucionado de 4 instincts (2026-02-24 → 2026-02-28)

---
*Creado: 2026-02-28*
*Generado automáticamente por: scripts/instinct-evolution.js*
