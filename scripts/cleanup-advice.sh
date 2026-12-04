#!/usr/bin/env bash
# Recomendação de limpeza do Docker depois das execuções locais do FinBank V2 (DEV-043).
# SÓ LEITURA: lista e mede o que os projetos finbank-v2 e finbank-v2-<sufixo> e os testes deixaram, e imprime
# os comandos de limpeza para você decidir. Não remove nada, não acessa rede e nunca recomenda recursos de outros projetos.
# Uso: scripts/cleanup-advice.sh [--project NOME]   (padrão: COMPOSE_PROJECT_NAME ou finbank-v2)
# Compatível com o Bash 3.2 do macOS.
set -euo pipefail
cd "$(dirname "$0")/.."

PATTERN='^finbank-v2(-[a-z0-9]+)*$'
COMPOSE_LABEL='com.docker.compose.project'
# Imagens base do V2: usadas no próximo build e nos testes; só informadas, nunca recomendadas.
# O verify.sh confere que os FROM e image: fixados nos repositórios estão nesta lista.
BASE_IMAGES='node:24.21.0-bookworm-slim postgres:18.6-alpine nginxinc/nginx-unprivileged:1.30.6-alpine koalaman/shellcheck:v0.11.0 otel/opentelemetry-collector:0.166.0 grafana/tempo:3.1.1 grafana/loki:3.7.11 prom/prometheus:v3.16.0 grafana/grafana:13.3.2'
BASE_PREFIX='testcontainers/ryuk:'

usage() {
  sed -n '2,6p' "$0" | sed 's/^# \{0,1\}//'
}

project="${COMPOSE_PROJECT_NAME:-finbank-v2}"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --project)
      [[ $# -ge 2 ]] || { echo "erro: --project exige um nome" >&2; exit 2; }
      project="$2"; shift 2 ;;
    -h|--help) usage; exit 0 ;;
    *) echo "erro: argumento desconhecido: $1" >&2; exit 2 ;;
  esac
done

if [[ ! "$project" =~ $PATTERN ]]; then
  echo "erro: projeto '$project' recusado; somente finbank-v2 ou finbank-v2-<sufixo>" >&2
  exit 2
fi

# Único ponto de acesso ao Docker: só comandos de leitura passam.
dk() {
  case "$1 ${2:-}" in
    "info "*|"ps "*|"images "*|"image inspect"|"volume ls"|"system df") command docker "$@" ;;
    *) echo "erro interno: comando do Docker não permitido neste script: $1 ${2:-}" >&2; exit 70 ;;
  esac
}

if ! dk info >/dev/null 2>&1; then
  echo "erro: Docker indisponível. Inicie o Docker (Docker Desktop ou o serviço) e rode de novo." >&2
  exit 1
fi

human() {
  awk -v b="${1:-0}" 'BEGIN {
    split("B kB MB GB TB", u, " "); i = 1;
    while (b >= 1000 && i < 5) { b /= 1000; i++ }
    if (i == 1) printf "%d %s", b, u[i]; else printf "%.1f %s", b, u[i];
  }'
}

is_base() {
  local ref
  for ref in $BASE_IMAGES; do
    [[ "$1" == "$ref" ]] && return 0
  done
  [[ "$1" == "$BASE_PREFIX"* ]]
}

# Imagens construídas pelo Compose dos projetos FinBank V2: separadas entre o projeto principal e os descartáveis.
main_images=''; main_images_bytes=0
disposable_images=''; disposable_images_bytes=0
for id in $(dk images --filter "label=$COMPOSE_LABEL" -q --no-trunc | sort -u); do
  info="$(dk image inspect "$id" --format "{{index .Config.Labels \"$COMPOSE_LABEL\"}}|{{.Size}}|{{range .RepoTags}}{{.}} {{end}}")"
  owner="${info%%|*}"; rest="${info#*|}"; bytes="${rest%%|*}"; tags="${rest#*|}"
  [[ "$owner" =~ $PATTERN ]] || continue
  name="${tags%% *}"; [[ -n "$name" ]] || name="${id#sha256:}"
  if is_base "$name"; then
    continue
  elif [[ "$owner" == "$project" ]]; then
    main_images="$main_images $name"; main_images_bytes=$((main_images_bytes + bytes))
  else
    disposable_images="$disposable_images $name"; disposable_images_bytes=$((disposable_images_bytes + bytes))
  fi
done

# Containers: só os parados entram; os em execução nunca são recomendados.
stopped=''; main_running=false
while IFS='|' read -r name state owner; do
  [[ -n "$name" && "$owner" =~ $PATTERN ]] || continue
  if [[ "$state" == "running" || "$state" == "restarting" || "$state" == "paused" ]]; then
    [[ "$owner" == "$project" ]] && main_running=true
  else
    stopped="$stopped $name"
  fi
done < <(dk ps -a --filter "label=$COMPOSE_LABEL" --format "{{.Names}}|{{.State}}|{{.Label \"$COMPOSE_LABEL\"}}")

# Sobras dos testes da API (testcontainers) que não estão em execução.
tests=''
while IFS='|' read -r name state; do
  [[ -n "$name" && "$state" != "running" ]] && tests="$tests $name"
done < <(dk ps -a --filter "label=org.testcontainers=true" --format '{{.Names}}|{{.State}}')

# Volumes dos projetos FinBank V2, com o tamanho informado pelo Docker.
sizes="$(dk system df -v --format '{{range .Volumes}}{{.Name}}|{{.Size}}{{println}}{{end}}')"
size_of() { printf '%s\n' "$sizes" | awk -F'|' -v n="$1" '$1 == n { print $2; exit }'; }
main_volumes=''; disposable_projects=''
while IFS='|' read -r name owner; do
  [[ -n "$name" && "$owner" =~ $PATTERN ]] || continue
  if [[ "$owner" == "$project" ]]; then
    main_volumes="$main_volumes $name ($(size_of "$name"))"
  elif [[ " $disposable_projects " != *" $owner "* ]]; then
    disposable_projects="$disposable_projects $owner"
  fi
done < <(dk volume ls --filter "label=$COMPOSE_LABEL" --format "{{.Name}}|{{.Label \"$COMPOSE_LABEL\"}}")

# Imagens órfãs e cache de build: globais (de todos os projetos da máquina).
dangling_count=0; dangling_bytes=0
for id in $(dk images --filter dangling=true -q --no-trunc | sort -u); do
  dangling_count=$((dangling_count + 1))
  dangling_bytes=$((dangling_bytes + $(dk image inspect "$id" --format '{{.Size}}')))
done
cache="$(dk system df --format '{{.Type}}|{{.Size}}|{{.Reclaimable}}' | awk -F'|' '$1 == "Build Cache" { print $2 "|" $3 }')"
cache_size="${cache%%|*}"; cache_reclaimable="${cache#*|}"

present_bases=''
for ref in $BASE_IMAGES; do
  dk image inspect "$ref" >/dev/null 2>&1 && present_bases="$present_bases $ref"
done
for ref in $(dk images --format '{{.Repository}}:{{.Tag}}' | grep "^$BASE_PREFIX" || true); do
  present_bases="$present_bases $ref"
done

count() { local n=0 _; for _ in $1; do n=$((n + 1)); done; echo "$n"; }
# Abaixo de 1 MB não vale recomendar (o Docker informa tamanhos como 26B ou 512kB).
relevant() { [[ -n "$1" && ! "$1" =~ ^[0-9.]+(B|kB)( |$) ]]; }
recommended=0
section() { printf '\n%s\n' "$1"; }
advise() { recommended=$((recommended + 1)); printf '  Recomendação: %s\n' "$1"; [[ -z "${2:-}" ]] || printf '  Impacto: %s\n' "$2"; }

echo "Recomendação de limpeza do Docker — FinBank V2 (somente leitura; nada foi removido)"
echo "Projeto principal: $project"

section "1. Imagens de projetos descartáveis (smokes e testes finbank-v2-<sufixo>)"
if [[ -n "$disposable_images" ]]; then
  echo "  $(count "$disposable_images") imagem(ns), ~$(human "$disposable_images_bytes"):$disposable_images"
  advise "docker image rm$disposable_images" "voltam a ser construídas no próximo smoke."
else
  echo "  Nada a limpar."
fi

section "2. Imagens do projeto principal ($project)"
if [[ -z "$main_images" ]]; then
  echo "  Nada a limpar."
elif [[ "$main_running" == true ]]; then
  echo "  $(count "$main_images") imagem(ns), ~$(human "$main_images_bytes"): em uso pelo ambiente no ar."
  echo "  Para liberar, pare antes com scripts/down.sh (os dados são preservados) e rode este script de novo."
else
  echo "  $(count "$main_images") imagem(ns), ~$(human "$main_images_bytes"):$main_images"
  advise "docker image rm$main_images" "o próximo docker compose up --build fica mais lento (os dados não são afetados)."
fi

section "3. Containers parados (projetos FinBank V2 e testes da API)"
all_stopped="$stopped$tests"
if [[ -n "$all_stopped" ]]; then
  echo "  $(count "$all_stopped") container(s):$all_stopped"
  advise "docker rm$all_stopped" "nenhum; containers em execução nunca entram nesta lista."
else
  echo "  Nada a limpar."
fi

section "4. Dados de projetos descartáveis (volumes)"
if [[ -n "$disposable_projects" ]]; then
  for owner in $disposable_projects; do
    echo "  Projeto $owner:"
    advise "scripts/reset-data.sh --confirm-destroy-finbank-v2-data --project $owner" "APAGA os dados desse projeto descartável (containers, rede e volume)."
  done
else
  echo "  Nada a limpar."
fi

section "5. Dados do projeto principal ($project)"
if [[ -n "$main_volumes" ]]; then
  echo "  Volume(s):$main_volumes"
  echo "  Mantido. Apagar destrói os dados do seu ambiente; se for mesmo o caso, leia 'Operação destrutiva' no README (scripts/reset-data.sh)."
else
  echo "  Nenhum volume."
fi

section "6. Imagens órfãs (<none>) — de todos os projetos da máquina"
if [[ "$dangling_count" -gt 0 ]]; then
  echo "  $dangling_count imagem(ns), ~$(human "$dangling_bytes")"
  advise "docker image prune" "remove as órfãs de TODOS os projetos da máquina, não só do FinBank V2."
else
  echo "  Nada a limpar."
fi

section "7. Cache de build — compartilhado por todos os projetos da máquina"
if relevant "$cache_reclaimable"; then
  echo "  Total: $cache_size; recuperável: $cache_reclaimable"
  advise "docker builder prune" "afeta o cache de TODOS os projetos; os próximos builds ficam mais lentos."
else
  echo "  Nada a limpar."
fi

section "8. Imagens base do FinBank V2 (mantidas)"
if [[ -n "$present_bases" ]]; then
  echo "  Mantidas, porque são usadas no próximo build e nos testes:$present_bases"
else
  echo "  Nenhuma presente."
fi

total="$(dk system df --format '{{.Type}}|{{.Size}}' | awk -F'|' '{ printf "%s%s: %s", (NR > 1 ? "; " : ""), $1, $2 }')"
printf '\nReferência: o Docker ocupa ao todo %s.\n' "$total"
echo "Recursos de outros projetos não são listados nem recomendados."
if [[ "$recommended" -eq 0 ]]; then
  echo "Nada a recomendar."
else
  echo "$recommended recomendação(ões) acima. Revise antes de copiar os comandos; este script não executa nenhum deles."
fi
