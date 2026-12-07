#!/usr/bin/env bash
# Jornadas no ambiente completo (DEV-077): sobe um projeto Compose descartável e novo, cria o facilitador e o cliente
# pela linha de comando do operador, roda as jornadas `test:e2e:stack` do finbank-v2-web vizinho e remove o projeto.
# Recusa o projeto persistente finbank-v2 e projetos que já existam. Usado também pelo workflow manual stack.yml.
# A senha da jornada vem de STACK_PASSWORD ou é gerada aqui; nunca é argumento nem é impressa.
# Requer Docker e o finbank-v2-web ao lado, com `npm ci` e o binário do Cypress (`npx cypress install`).
# Uso: scripts/stack-journeys.sh --project finbank-v2-<sufixo> --env-file ARQUIVO [--keep]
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
    *) echo "erro: opção desconhecida: $1" >&2; exit 2 ;;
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
env_file="$(cd "$(dirname "$env_file")" && pwd)/$(basename "$env_file")"
web="$(cd .. && pwd)/finbank-v2-web"
if [[ ! -d "$web/node_modules" ]]; then
  echo "erro: $web sem dependências; rode npm ci e npx cypress install nele" >&2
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
web_port="$(setting WEB_HOST_PORT 18080)"

ALIAS="turma-jornada"
FACILITATOR_EMAIL="facilitador@example.test"
CUSTOMER_EMAIL="cliente@example.test"
password="${STACK_PASSWORD:-$(od -An -N24 -tx1 /dev/urandom | tr -d ' \n')}"

dc() { docker compose --progress quiet -p "$project" --env-file "$env_file" "$@"; }
# O perfil admin só na remoção, para levar também o que a linha de comando do operador criou.
dc_all() { dc --profile admin "$@"; }
admin() { printf '%s\n' "$password" | COMPOSE_ENV_FILES="$env_file" scripts/admin.sh --project "$project" "$@" >/dev/null; }

# Em falha: estado dos serviços e o fim dos logs (a aplicação registra por lista de permissão, sem segredos).
diagnose() {
  echo "--- estado dos serviços do projeto $project" >&2
  dc ps -a >&2 || true
  for service in migrate api worker web; do
    echo "--- últimas linhas do log: $service" >&2
    dc logs --no-color --tail 200 "$service" >&2 || true
  done
}

teardown() {
  local status=$?
  if [[ "$status" -ne 0 ]]; then
    diagnose
  fi
  if [[ "$keep" == true ]]; then
    echo "Projeto '$project' mantido (--keep). Para remover: docker compose -p $project --env-file $env_file --profile admin down --volumes --remove-orphans"
  else
    dc_all down --volumes --remove-orphans >/dev/null 2>&1 || true
    if [[ -n "$(docker ps -aq --filter "label=com.docker.compose.project=$project")$(docker volume ls -q --filter "label=com.docker.compose.project=$project")" ]]; then
      echo "aviso: restaram containers ou volumes do projeto '$project'" >&2
    fi
  fi
  exit "$status"
}
trap teardown EXIT

echo "1/3 subir o projeto $project"
dc up -d --build --wait

echo "2/3 facilitador e cliente pela linha de comando do operador"
admin bootstrap --alias "$ALIAS" --email "$FACILITATOR_EMAIL"
admin customer create --alias "$ALIAS" --email "$CUSTOMER_EMAIL"

echo "3/3 jornadas test:e2e:stack"
(
  cd "$web"
  STACK_URL="http://127.0.0.1:$web_port" STACK_ALIAS="$ALIAS" STACK_CUSTOMER_EMAIL="$CUSTOMER_EMAIL" \
    STACK_FACILITATOR_EMAIL="$FACILITATOR_EMAIL" STACK_PASSWORD="$password" npm run test:e2e:stack
)
echo "jornadas concluídas no projeto $project"
