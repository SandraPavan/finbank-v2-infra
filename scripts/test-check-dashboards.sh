#!/usr/bin/env bash
# Teste do scripts/check-dashboards.sh (DEV-064): aprova os dashboards versionados e recusa cópias alteradas com um
# problema cada (label de turma, métrica desconhecida, edição pela interface, outro datasource, PromQL inválido, variável
# extra, limiar colorido, link externo e JSON inválido). Usa só pastas temporárias; requer Docker e as imagens fixadas.
# Uso: scripts/test-check-dashboards.sh
set -euo pipefail
cd "$(dirname "$0")/.."

NODE_IMAGE="node:24.21.0-bookworm-slim"
CHECK="$PWD/scripts/check-dashboards.sh"
SOURCE="$PWD/observability/grafana/dashboards/tecnico.json"
failures=0
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

echo "caso válido: dashboards versionados"
if ! "$CHECK" >/dev/null 2>&1; then
  echo "FALHOU: os dashboards versionados deveriam ser aprovados" >&2
  failures=$((failures + 1))
fi

# Cria uma cópia do dashboard técnico alterada por um trecho de JavaScript (recebe `d`, o dashboard) e espera recusa.
refuse() {
  local name="$1" change="$2" case_dir="$work/$1"
  mkdir -p "$case_dir"
  docker run --rm --network none -v "$SOURCE:/in.json:ro" "$NODE_IMAGE" node -e "
    let d = JSON.parse(require('fs').readFileSync('/in.json', 'utf8'));
    const panel = d.panels.find((p) => p.type === 'timeseries');
    $change;
    process.stdout.write(typeof d === 'string' ? d : JSON.stringify(d));" > "$case_dir/tecnico.json"
  local reason
  if reason="$("$CHECK" "$case_dir" 2>&1 >/dev/null)"; then
    echo "FALHOU: o caso '$name' deveria ser recusado" >&2
    failures=$((failures + 1))
  else
    echo "recusado como esperado: $name ($(grep -m1 -iE 'erro|error|FAILED' <<<"$reason" | cut -c1-110))"
  fi
}

refuse label-de-turma "panel.targets[0].expr = 'sum by (workspace_id) (finbank_pix_payments_total)'"
refuse metrica-desconhecida "panel.targets[0].expr = 'sum(rate(alguma_outra_metrica[5m]))'"
refuse editavel "d.editable = true"
refuse outro-datasource "panel.datasource = { type: 'loki', uid: 'finbank-loki' }"
refuse promql-invalido "panel.targets[0].expr = 'sum(rate(finbank_pix_payments_total[5m])'"
refuse variavel-extra "d.templating.list.push({ ...d.templating.list[0], name: 'turma' })"
refuse legenda-com-label "panel.targets[0].legendFormat = '{{customer_id}}'"
refuse limiar-colorido "panel.fieldConfig.defaults.thresholds.steps.push({ color: 'red', value: 1 })"
refuse link-externo "d.links[0].url = 'https://exemplo.test/'"
refuse json-invalido "d = '{ inválido'"

if (( failures > 0 )); then
  echo "$failures caso(s) falharam" >&2
  exit 1
fi
echo "teste do check-dashboards concluído"
