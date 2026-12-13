# Regole Kyverno

Questa cartella è vuota fino al **Ciclo 4** (Server MCP di conformità + Kyverno).

Convenzioni per ogni Regola:
- una `ValidatingPolicy` (`policies.kyverno.io`, basata su CEL) per file, chiamata come il Controllo che applica (es. `a-8-9-run-as-non-root.yaml`). **Non usare `ClusterPolicy`**: da Kyverno 1.20 è deprecata (verificato sul cluster del laboratorio con il chart che installa Kyverno 1.20, dicembre 2026). Guida alla migrazione: https://kyverno.io/docs/guides/migration-to-cel/
- annotazioni obbligatorie:
  - `claudit.io/controls`: ID dei Controlli ISO 27001, separati da virgola (es. `A.8.9`)
  - `claudit.io/requirements`: Requisiti NIS2 (es. `NIS2-21.2.e`)
  - `claudit.io/policy`: riferimento alla Policy (es. `POL-07 §3.1`)
- test accanto alla Regola, in `tests/<nome>/kyverno-test.yaml`, da eseguire con `kyverno test`
