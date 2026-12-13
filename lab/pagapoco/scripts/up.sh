#!/usr/bin/env bash
# Avvia l'Azienda di laboratorio in locale: cluster kind + Kyverno + workload di PagaPoco.
# Requisiti: docker, kind, kubectl, helm.
# Uso: ./up.sh            (ultima versione del chart Kyverno)
#      KYVERNO_CHART_VERSION=x.y.z ./up.sh
set -euo pipefail

HERE="$(cd "$(dirname "$0")/.." && pwd)"

if ! kind get clusters | grep -qx pagapoco; then
  kind create cluster --config "$HERE/k8s/kind-config.yaml"
fi

helm repo add kyverno https://kyverno.github.io/kyverno/ >/dev/null 2>&1 || true
helm repo update kyverno >/dev/null
helm upgrade --install kyverno kyverno/kyverno \
  --namespace kyverno --create-namespace --wait \
  ${KYVERNO_CHART_VERSION:+--version "$KYVERNO_CHART_VERSION"}

kubectl apply -f "$HERE/k8s/manifests/"

# Le Regole Kyverno vengono applicate solo se ce ne sono (dal Ciclo 4 in poi).
if compgen -G "$HERE/k8s/kyverno/*.yaml" >/dev/null; then
  kubectl apply -f "$HERE/k8s/kyverno/"
fi

kubectl -n payments get pods
