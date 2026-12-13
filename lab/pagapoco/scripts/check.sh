#!/usr/bin/env bash
# Verifiche dell'Azienda di laboratorio che non richiedono cloud né cluster.
# Requisiti: terraform >= 1.7. Facoltativo: checkov.
set -euo pipefail

TF="$(cd "$(dirname "$0")/../infra/terraform" && pwd)"

terraform -chdir="$TF" init -backend=false -input=false >/dev/null
terraform -chdir="$TF" validate
terraform -chdir="$TF" test

if command -v checkov >/dev/null; then
  # --soft-fail: gli Scostamenti sono presenti apposta, il report è un dato, non un errore.
  checkov -d "$TF" --framework terraform --compact --soft-fail
else
  echo "checkov non installato: analisi statica saltata."
fi
