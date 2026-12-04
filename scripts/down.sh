#!/usr/bin/env bash
# Para o ambiente FinBank V2 preservando os dados (nunca remove volumes). Também para os containers da stack de
# observabilidade (DEV-062), declarados só no compose.observability.yaml, sem remover os volumes dela.
set -euo pipefail
cd "$(dirname "$0")/.."

for arg in "$@"; do
  case "$arg" in
    -v|--volumes|--volumes=*)
      echo "erro: down.sh preserva dados; para remover dados use scripts/reset-data.sh" >&2
      exit 2 ;;
  esac
done

exec docker compose down --remove-orphans "$@"
