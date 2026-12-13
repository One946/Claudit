#!/usr/bin/env bash
# Elimina il cluster kind dell'Azienda di laboratorio.
set -euo pipefail
kind delete cluster --name pagapoco
