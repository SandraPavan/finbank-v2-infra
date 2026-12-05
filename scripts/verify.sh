#!/usr/bin/env bash
# Verificações estáticas do finbank-v2-infra (DEV-007). Não sobe containers nem toca volumes. A verificação de ponta a
# ponta da observabilidade, que sobe containers num projeto descartável, é scripts/verify-observability.sh (DEV-062).
# Requer Docker (Compose e imagem do shellcheck).
set -euo pipefail
cd "$(dirname "$0")/.."

SHELLCHECK_IMAGE="koalaman/shellcheck:v0.11.0"

echo "1/10 compose config com .env.example (deve passar)"
docker compose --env-file .env.example config --quiet

# O modo HTTP local só é aceitável com a API publicada apenas em loopback (DEV-017).
resolved="$(docker compose --env-file .env.example config --format json)"
if ! grep -q '"COOKIE_TRANSPORT": "local-http"' <<<"$resolved"; then
  echo "erro: a API do Compose local deve declarar COOKIE_TRANSPORT=local-http" >&2
  exit 1
fi
if ! grep -q '"FINBANK_ENVIRONMENT": "ISOLATED"' <<<"$resolved"; then
  echo "erro: a API do Compose local deve declarar FINBANK_ENVIRONMENT=ISOLATED (só vale com portas em 127.0.0.1)" >&2
  exit 1
fi
if [ "$(grep -c '"published":' <<<"$resolved")" != "$(grep -c '"host_ip": "127.0.0.1"' <<<"$resolved")" ]; then
  echo "erro: toda porta publicada deve estar ligada a 127.0.0.1" >&2
  exit 1
fi

# A linha de comando do operador só roda sob demanda (DEV-019).
if docker compose --env-file .env.example config --services | grep -qx admin; then
  echo "erro: o serviço admin não pode subir por padrão" >&2
  exit 1
fi
with_admin="$(docker compose --env-file .env.example --profile admin config --format json)"
if [ "$(grep -c '"published":' <<<"$with_admin")" != "$(grep -c '"published":' <<<"$resolved")" ]; then
  echo "erro: o serviço admin não pode publicar portas" >&2
  exit 1
fi

echo "2/10 compose config sem segredos (deve falhar)"
if env -u POSTGRES_USER -u POSTGRES_PASSWORD -u POSTGRES_DB -u RUNTIME_DB_USER -u RUNTIME_DB_PASSWORD \
  docker compose --env-file /dev/null config --quiet >/dev/null 2>&1; then
  echo "erro: compose config aceitou configuração sem segredos obrigatórios" >&2
  exit 1
fi
# Sem as credenciais do usuário de execução (DEV-012) também deve falhar.
runtime_missing="$(mktemp)"
trap 'rm -f "$runtime_missing"' EXIT
grep -v '^RUNTIME_DB_' .env.example >"$runtime_missing"
if env -u RUNTIME_DB_USER -u RUNTIME_DB_PASSWORD \
  docker compose --env-file "$runtime_missing" config --quiet >/dev/null 2>&1; then
  echo "erro: compose config aceitou configuração sem o usuário de execução" >&2
  exit 1
fi

echo "3/10 sintaxe dos scripts (bash -n)"
for script in scripts/*.sh; do
  bash -n "$script"
done

echo "4/10 shellcheck ($SHELLCHECK_IMAGE)"
scripts_to_check=()
for script in scripts/*.sh; do
  scripts_to_check+=("$(basename "$script")")
done
docker run --rm -v "$PWD/scripts:/mnt:ro" -w /mnt "$SHELLCHECK_IMAGE" "${scripts_to_check[@]}"

echo "5/10 contrato web → API idêntico nos dois repositórios"
pact="finbank-v2-web-finbank-v2-api.json"
if ! cmp -s "../finbank-v2-web/pacts/$pact" "../finbank-v2-api/test/contract/pacts/$pact"; then
  echo "erro: o pacto da web difere da cópia da API (copie finbank-v2-web/pacts/ para finbank-v2-api/test/contract/pacts/ e rode npm run test:contract na API)" >&2
  exit 1
fi

echo "6/10 imagens base fixadas presentes na recomendação de limpeza (DEV-043)"
advice="scripts/cleanup-advice.sh"
bases="$(grep -E "^BASE_IMAGES=" "$advice")"
pinned="$( { grep -hoE '^FROM [^ ]+:[^ ]+' ../finbank-v2-api/Dockerfile ../finbank-v2-web/Dockerfile | cut -d' ' -f2; grep -hoE 'image: [^ ]+' compose.yaml compose.observability.yaml | cut -d' ' -f2; } | sort -u)"
for image in $pinned; do
  if [[ " ${bases#*=} " != *"$image"* ]]; then
    echo "erro: a imagem base $image não está em BASE_IMAGES de $advice; atualize a lista" >&2
    exit 1
  fi
done

echo "7/10 recomendação de limpeza só lê o Docker (DEV-043)"
if grep -nE '(^|[;&|(]|\$\()[[:space:]]*docker[[:space:]]' "$advice"; then
  echo "erro: $advice executa o docker fora da função de leitura dk()" >&2
  exit 1
fi
if [ "$(grep -c 'command docker' "$advice")" != "1" ]; then
  echo "erro: $advice deve chamar o docker só dentro de dk()" >&2
  exit 1
fi

echo "8/10 stack de observabilidade opcional (DEV-062)"
# Sem o arquivo da stack: nenhum serviço dela e a exportação da API e do worker desligada.
for service in otel-collector tempo loki prometheus grafana; do
  if docker compose --env-file .env.example config --services | grep -qx "$service"; then
    echo "erro: o serviço $service só pode existir com compose.observability.yaml" >&2
    exit 1
  fi
done
if grep -qE '"(TRACE|LOG|METRIC)_EXPORTER": "otlp"' <<<"$resolved"; then
  echo "erro: sem compose.observability.yaml a exportação OTLP deve ficar desligada" >&2
  exit 1
fi
observability="$(docker compose --env-file .env.example -f compose.yaml -f compose.observability.yaml config --format json)"
# Com a stack: só o Grafana é publicado a mais, e em 127.0.0.1; Collector, Tempo, Loki e Prometheus ficam internos.
if [ "$(grep -c '"published":' <<<"$observability")" != "$(( $(grep -c '"published":' <<<"$resolved") + 1 ))" ] \
  || [ "$(grep -c '"published":' <<<"$observability")" != "$(grep -c '"host_ip": "127.0.0.1"' <<<"$observability")" ]; then
  echo "erro: com a stack de observabilidade, só o Grafana pode ser publicado, e em 127.0.0.1" >&2
  exit 1
fi
for variable in TRACE_EXPORTER LOG_EXPORTER METRIC_EXPORTER; do
  # Indentação do environment de um serviço (a âncora x-otlp também aparece, no nível de cima).
  if [ "$(grep -c "^        \"$variable\": \"otlp\"" <<<"$observability")" != 2 ]; then
    echo "erro: com a stack, a API e o worker devem declarar $variable=otlp" >&2
    exit 1
  fi
done
grep -q '"GF_AUTH_ANONYMOUS_ENABLED": "false"' <<<"$observability" || { echo "erro: o Grafana não pode aceitar acesso anônimo" >&2; exit 1; }
grafana_missing="$(mktemp)"
trap 'rm -f "$runtime_missing" "$grafana_missing"' EXIT
grep -v '^OBS_GRAFANA_ADMIN_PASSWORD=' .env.example >"$grafana_missing"
if env -u OBS_GRAFANA_ADMIN_PASSWORD \
  docker compose --env-file "$grafana_missing" -f compose.yaml -f compose.observability.yaml config --quiet >/dev/null 2>&1; then
  echo "erro: a stack de observabilidade aceitou configuração sem a senha do Grafana" >&2
  exit 1
fi

echo "9/10 dashboards do Grafana versionados (DEV-064)"
scripts/check-dashboards.sh

echo "10/10 links relativos dos documentos (DEV-067)"
scripts/check-doc-links.sh

echo "verificações do infra concluídas"
