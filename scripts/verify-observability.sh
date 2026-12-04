#!/usr/bin/env bash
# Verificação de ponta a ponta da stack local de observabilidade (DEV-062), num projeto Compose DESCARTÁVEL.
# Sobe compose.yaml + compose.observability.yaml, faz pedidos reais e confere, pela rede interna do projeto:
# trace da API e do worker no Tempo, log com o mesmo traceId no Loki, só os índices permitidos no Loki, alvos do
# Prometheus no ar, métricas da API e do worker no Prometheus só com labels permitidos (DEV-063), fontes de dados do Grafana com login (sem acesso anônimo), dashboards
# provisionados e não editáveis com as consultas executando no Prometheus e "sem dados" com a API parada (DEV-064) e a API e o worker operando com o Collector
# parado. No fim remove containers, rede e volumes DO PROJETO INFORMADO (use --keep para inspecionar antes).
# Recusa o projeto persistente finbank-v2 e projetos que já existam.
# Uso: scripts/verify-observability.sh --project finbank-v2-<sufixo> --env-file ARQUIVO [--keep]
set -euo pipefail
cd "$(dirname "$0")/.."

project=""
env_file=""
keep=false
while [[ $# -gt 0 ]]; do
  case "$1" in
    --project)
      [[ $# -ge 2 ]] || { echo "erro: --project exige um nome" >&2; exit 2; }
      project="$2"; shift 2 ;;
    --env-file)
      [[ $# -ge 2 ]] || { echo "erro: --env-file exige um arquivo" >&2; exit 2; }
      env_file="$2"; shift 2 ;;
    --keep) keep=true; shift ;;
    *) echo "erro: argumento desconhecido: $1" >&2; exit 2 ;;
  esac
done

if [[ ! "$project" =~ ^finbank-v2(-[a-z0-9]+)+$ ]]; then
  echo "erro: informe um projeto descartável finbank-v2-<sufixo> (o persistente finbank-v2 é recusado)" >&2
  exit 2
fi
if [[ -z "$env_file" || ! -f "$env_file" ]]; then
  echo "erro: informe --env-file com as credenciais e portas do projeto descartável" >&2
  exit 2
fi
if [[ -n "$(docker ps -aq --filter "label=com.docker.compose.project=$project")$(docker volume ls -q --filter "label=com.docker.compose.project=$project")" ]]; then
  echo "erro: o projeto '$project' já tem containers ou volumes; use um nome novo" >&2
  exit 2
fi

setting() {
  local line
  line="$(grep -E "^$1=" "$env_file" | tail -n 1 || true)"
  if [[ -n "$line" ]]; then printf '%s' "${line#*=}"; else printf '%s' "$2"; fi
}
api_port="$(setting API_HOST_PORT 13000)"
grafana_port="$(setting GRAFANA_HOST_PORT 13300)"
grafana_user="$(setting OBS_GRAFANA_ADMIN_USER '')"
grafana_password="$(setting OBS_GRAFANA_ADMIN_PASSWORD '')"

dc() { docker compose --progress quiet -p "$project" --env-file "$env_file" -f compose.yaml -f compose.observability.yaml "$@"; }
# Consultas internas pelo wget do container do Prometheus: Collector, Tempo e Loki não são publicados no host.
internal() { dc exec -T prometheus wget -qO- "$1"; }
fail() { echo "erro: $*" >&2; exit 1; }

teardown() {
  if [[ "$keep" == true ]]; then
    echo "Projeto '$project' mantido (--keep). Para remover: docker compose -p $project --env-file $env_file -f compose.yaml -f compose.observability.yaml down --volumes --remove-orphans"
    return
  fi
  dc down --volumes --remove-orphans >/dev/null 2>&1 || true
  if [[ -n "$(docker volume ls -q --filter "label=com.docker.compose.project=$project")" ]]; then
    echo "aviso: restaram volumes do projeto '$project'" >&2
  fi
}
trap teardown EXIT

# Espera até o comando produzir uma saída que contenha o trecho esperado.
wait_for() {
  local expected="$1" tries="$2"; shift 2
  local out=""
  for _ in $(seq "$tries"); do
    out="$("$@" 2>/dev/null || true)"
    if [[ "$out" == *"$expected"* ]]; then return 0; fi
    sleep 2
  done
  return 1
}

new_trace() { od -An -N16 -tx1 /dev/urandom | tr -d ' \n'; }
request() { curl -s -o /dev/null -w '%{http_code}' -H "traceparent: 00-$1-00f067aa0ba902b7-01" "http://127.0.0.1:$api_port/api/v1/auth/csrf"; }
loki_query() { internal "http://loki:3100/loki/api/v1/query_range?query=$1&limit=5&since=15m"; }
grafana() { curl -s -K <(printf 'user = "%s:%s"\n' "$grafana_user" "$grafana_password") "http://127.0.0.1:$grafana_port$1"; }

echo "1/10 subir o projeto $project com a stack"
dc up -d --wait --build >/dev/null

echo "2/10 trace e log do mesmo pedido da API (Tempo e Loki)"
trace_id="$(new_trace)"
[[ "$(request "$trace_id")" == 200 ]] || fail "a API não respondeu 200"
wait_for '"finbank-v2-api"' 30 internal "http://tempo:3200/api/v2/traces/$trace_id" || fail "trace $trace_id da API não chegou ao Tempo"
wait_for "$trace_id" 30 loki_query "%7Bservice_name%3D%22finbank-v2-api%22%7D%20%7C%3D%20%22$trace_id%22" \
  || fail "log com o traceId $trace_id não chegou ao Loki"

echo "3/10 trace e log do worker"
wait_for '"rootServiceName":"finbank-v2-worker"' 30 internal 'http://tempo:3200/api/search?q=%7Bresource.service.name%3D%22finbank-v2-worker%22%7D&limit=1' \
  || fail "nenhum trace do worker no Tempo"
wait_for '"service_name":"finbank-v2-worker"' 30 loki_query '%7Bservice_name%3D%22finbank-v2-worker%22%7D' || fail "nenhum log do worker no Loki"

echo "4/10 só os índices permitidos no Loki; alvos do Prometheus no ar"
labels="$(internal 'http://loki:3100/loki/api/v1/labels?since=15m')"
for label in $(grep -oE '"[a-z_]+"' <<<"${labels#*\"data\":}" | tr -d '"'); do
  case "$label" in
    service_name|deployment_environment_name|level) ;;
    *) fail "índice não permitido no Loki: $label" ;;
  esac
done
targets="$(internal 'http://127.0.0.1:9090/api/v1/targets?state=active')"
[[ "$(grep -o '"health":"up"' <<<"$targets" | wc -l | tr -d ' ')" == 4 ]] || fail "nem todos os alvos do Prometheus estão no ar"

echo "5/10 métricas da API e do worker no Prometheus, só com labels permitidos (DEV-063)"
prom_query() { internal "http://127.0.0.1:9090/api/v1/query?query=$1"; }
wait_for '"job":"finbank-v2-api"' 45 prom_query 'finbank_http_server_request_duration_seconds_count' || fail "métricas HTTP da API não chegaram ao Prometheus"
wait_for '"job":"finbank-v2-worker"' 45 prom_query 'finbank_worker_cycles_total' || fail "ciclos do worker não chegaram ao Prometheus"
wait_for '"finbank_queue":"OUTBOX_PENDING"' 45 prom_query 'finbank_backlog' || fail "filas do worker não chegaram ao Prometheus"
series="$(internal 'http://127.0.0.1:9090/api/v1/series?match%5B%5D=%7B__name__%3D~%22finbank_.%2B%22%7D')"
for label in $(grep -oE '"[a-z_]+":' <<<"${series#*\"data\":}" | tr -d '":' | sort -u); do
  case "$label" in
    __name__|job|instance|le|deployment_environment_name|otel_scope_name|otel_scope_version|otel_scope_schema_url) ;;
    http_request_method|http_route|http_response_status_class) ;;
    finbank_failure_class|finbank_result|finbank_reason|finbank_modality|finbank_operation_type|finbank_kind|finbank_queue) ;;
    *) fail "label não permitido nas métricas da aplicação: $label" ;;
  esac
done

echo "6/10 Grafana: login exigido e fontes de dados saudáveis"
anonymous="$(curl -s -o /dev/null -w '%{http_code}' "http://127.0.0.1:$grafana_port/api/datasources")"
[[ "$anonymous" == 401 ]] || fail "o Grafana respondeu $anonymous sem login (esperado 401)"
for uid in finbank-tempo finbank-loki finbank-prometheus; do
  [[ "$(grafana "/api/datasources/uid/$uid/health")" == *'"status":"OK"'* ]] || fail "fonte de dados $uid sem saúde no Grafana"
done

echo "7/10 dashboards provisionados, não editáveis, e consultas executando no Prometheus (DEV-064)"
for uid in finbank-tecnico finbank-dominio; do
  board="$(grafana "/api/dashboards/uid/$uid")"
  [[ "$board" == *'"provisioned":true'* && "$board" == *'"folderTitle":"FinBank V2"'* ]] || fail "dashboard $uid não provisionado na pasta FinBank V2"
done
deleted="$(curl -s -o /dev/null -w '%{http_code}' -K <(printf 'user = "%s:%s"\n' "$grafana_user" "$grafana_password") -X DELETE "http://127.0.0.1:$grafana_port/api/dashboards/uid/finbank-tecnico")"
[[ "$deleted" == 400 ]] || fail "o Grafana aceitou excluir um dashboard provisionado ($deleted)"
# Séries obrigatórias depois dos pedidos técnicos deste script; as de domínio dependem de operações (jornadas da web).
required="Pedidos sem erro de servidor (5 min)|API: segundos desde o último envio|Worker: segundos desde o último envio|Worker: segundos desde o último ciclo|Requisições por classe de status|Ciclos do worker por resultado|Filas da outbox|Memória da API e do worker|Memória da stack|Alvos coletados no ar"
for _ in $(seq 6); do request "$(new_trace)" >/dev/null; sleep 5; done
queries="$(scripts/check-dashboards.sh --queries)"
while IFS=$'\t' read -r uid title query; do
  result="$(internal "http://127.0.0.1:9090/api/v1/query?query=$query" </dev/null)"
  [[ "$result" == *'"status":"success"'* ]] || fail "consulta do painel '$title' ($uid) falhou no Prometheus"
  if [[ "|$required|" == *"|$title|"* && "$result" != *'"metric"'* ]]; then
    fail "o painel '$title' ($uid) ficou sem séries depois dos pedidos"
  fi
done <<<"$queries"

echo "8/10 API parada: disponibilidade da API sem dados (nunca 100%)"
liveness="$(grep -F $'\tAPI: segundos desde o último envio\t' <<<"$queries" | cut -f3)"
availability="$(grep -F $'\tPedidos sem erro de servidor (5 min)\t' <<<"$queries" | cut -f3)"
dc stop api >/dev/null
wait_for '"result":[]' 45 internal "http://127.0.0.1:9090/api/v1/query?query=$liveness" || fail "o painel de envio da API não ficou sem dados com a API parada"
[[ "$(internal "http://127.0.0.1:9090/api/v1/query?query=$availability")" == *'"result":[]'* ]] || fail "a disponibilidade da API não ficou sem dados com a API parada"
dc start api >/dev/null
api_back=false
for _ in $(seq 30); do
  if [[ "$(dc ps --format '{{.Health}}' api)" == healthy ]]; then api_back=true; break; fi
  sleep 2
done
[[ "$api_back" == true ]] || fail "a API não voltou a ficar saudável"

echo "9/10 Collector parado: API e worker seguem operando"
dc stop otel-collector >/dev/null
[[ "$(request "$(new_trace)")" == 200 ]] || fail "a API deixou de responder com o Collector parado"
sleep 10
[[ "$(dc ps --format '{{.Health}}' worker)" == healthy ]] || fail "o worker deixou de ficar saudável com o Collector parado"
[[ "$(dc ps --format '{{.Health}}' api)" == healthy ]] || fail "a API deixou de ficar saudável com o Collector parado"
dc start otel-collector >/dev/null

echo "10/10 Collector de volta: envio retomado"
trace_id="$(new_trace)"
wait_for 200 15 request "$trace_id" || fail "a API não respondeu depois da volta do Collector"
wait_for '"finbank-v2-api"' 30 internal "http://tempo:3200/api/v2/traces/$trace_id" || fail "o envio não foi retomado depois da volta do Collector"

echo "verificação da observabilidade concluída"
