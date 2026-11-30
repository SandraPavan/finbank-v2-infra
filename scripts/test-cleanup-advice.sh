#!/usr/bin/env bash
# Teste do scripts/cleanup-advice.sh (DEV-043) contra projetos Compose descartáveis criados só para isto.
# Requer Docker e a imagem postgres:18.6-alpine local (não faz pull). Remove tudo o que criou ao terminar.
# Uso: scripts/test-cleanup-advice.sh
set -euo pipefail
cd "$(dirname "$0")/.."

BASE='postgres:18.6-alpine'
ADVICE="$PWD/scripts/cleanup-advice.sh"
OURS='finbank-v2-cleanuptest'
RUNNING='finbank-v2-cleanuptest-run'
MAIN='finbank-v2-cleanuptest-main'
OTHER='outro-projeto-cleanuptest'
failures=0

if ! docker image inspect "$BASE" >/dev/null 2>&1; then
  echo "erro: imagem $BASE ausente; rode antes os testes da API ou docker compose up (este teste não faz pull)" >&2
  exit 1
fi

work="$(mktemp -d)"
cleanup() {
  for p in "$OURS" "$RUNNING" "$MAIN" "$OTHER"; do
    docker compose -p "$p" -f "$work/$p/compose.yaml" down -v --rmi local --remove-orphans >/dev/null 2>&1 || true
  done
  rm -rf "$work"
}
trap cleanup EXIT

# Projeto mínimo: imagem construída a partir da base local, um container e um volume nomeado.
project() {
  local name="$1" command="$2"
  mkdir -p "$work/$name"
  printf 'FROM %s\n' "$BASE" >"$work/$name/Dockerfile"
  cat >"$work/$name/compose.yaml" <<EOF
name: $name
services:
  app:
    build: .
    entrypoint: $command
    volumes: [data:/data]
volumes:
  data: {}
EOF
  docker compose -p "$name" -f "$work/$name/compose.yaml" build --quiet >/dev/null
}

# Cada verificação é um comando: sucesso conta como ok, qualquer outro código como falha.
check() {
  local description="$1"
  shift
  if "$@"; then
    echo "ok   - $description"
  else
    echo "FALHA - $description"
    failures=$((failures + 1))
  fi
}
has() { grep -q -- "$1" <<<"$output"; }
lacks() { ! grep -q -- "$1" <<<"$output"; }
equal() { [[ "$1" == "$2" ]]; }
rm_line_lacks() { ! grep "docker rm" <<<"$output" | grep -q -- "$1"; }

project "$OURS" '["true"]'
project "$MAIN" '["true"]'
project "$OTHER" '["true"]'
project "$RUNNING" '["sleep", "300"]'
for p in "$OURS" "$MAIN" "$OTHER"; do
  docker compose -p "$p" -f "$work/$p/compose.yaml" create >/dev/null 2>&1
done
docker compose -p "$RUNNING" -f "$work/$RUNNING/compose.yaml" up -d >/dev/null 2>&1

snapshot() { { docker ps -a -q; docker images -q; docker volume ls -q; } | sort; }
before="$(snapshot)"
set +e
output="$(/bin/bash "$ADVICE" --project "$MAIN")"
status=$?
set -e
after="$(snapshot)"

check "sai com 0 mesmo com recomendações" equal "$status" 0
check "estado do Docker igual antes e depois (nada removido)" equal "$before" "$after"
check "imagens do projeto descartável recomendadas" has "docker image rm.* $OURS-app"
check "container parado do projeto descartável recomendado" has "docker rm.* $OURS-app-1"
check "container em execução nunca recomendado" rm_line_lacks "$RUNNING-app-1"
check "dados do descartável pelo reset-data.sh do próprio projeto" has "reset-data.sh --confirm-destroy-finbank-v2-data --project $OURS\$"
check "volume do principal só informado" has "${MAIN}_data"
check "volume do principal sem comando de remoção" lacks "--project $MAIN\$"
check "projeto alheio nunca aparece" lacks "$OTHER"
check "nenhum comando executado de fato (só recomendações impressas)" has "nada foi removido"

set +e
DOCKER_HOST='tcp://127.0.0.1:1' /bin/bash "$ADVICE" >/dev/null 2>"$work/err"
status_down=$?
/bin/bash "$ADVICE" --project outro >/dev/null 2>&1
status_invalid=$?
set -e
check "Docker indisponível: saída 1" equal "$status_down" 1
check "Docker indisponível: mensagem clara" grep -q "Docker indisponível" "$work/err"
check "projeto fora do padrão: saída 2" equal "$status_invalid" 2

if [[ "$failures" -gt 0 ]]; then
  printf '\n%s\n' "$output"
  echo "$failures verificação(ões) falharam" >&2
  exit 1
fi
echo "todas as verificações passaram"
