#!/usr/bin/env bash
# Verificação estática dos dashboards do Grafana (DEV-064): regras de scripts/check-dashboards.mjs na imagem Node fixada
# e sintaxe PromQL de cada consulta pelo promtool da imagem do Prometheus fixada. Não sobe a stack.
# Uso: scripts/check-dashboards.sh [DIRETÓRIO]   (padrão: observability/grafana/dashboards)
#      scripts/check-dashboards.sh --queries [DIRETÓRIO]   (só imprime as consultas, para verify-observability.sh)
set -euo pipefail
cd "$(dirname "$0")/.."

NODE_IMAGE="node:24.21.0-bookworm-slim"
PROMETHEUS_IMAGE="prom/prometheus:v3.16.0"

mode=""
if [[ "${1:-}" == "--queries" ]]; then
  mode="--queries"; shift
fi
dir="$(cd "${1:-observability/grafana/dashboards}" && pwd)"
script="$PWD/scripts/check-dashboards.mjs"

checker() { docker run --rm --network none -v "$dir:/dashboards:ro" -v "$script:/check.mjs:ro" "$NODE_IMAGE" node /check.mjs /dashboards "$@"; }

if [[ "$mode" == "--queries" ]]; then
  checker --queries
  exit 0
fi

checker
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
checker --rules > "$work/rules.json"
# O promtool roda como usuário sem privilégios na imagem; no Linux, o diretório de mktemp (700) não seria legível.
chmod 755 "$work"
chmod 644 "$work/rules.json"
docker run --rm --network none -v "$work:/rules:ro" --entrypoint promtool "$PROMETHEUS_IMAGE" check rules /rules/rules.json >/dev/null
echo "sintaxe PromQL conferida pelo promtool"
