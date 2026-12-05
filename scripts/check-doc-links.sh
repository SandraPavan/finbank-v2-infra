#!/usr/bin/env bash
# Verificação dos links relativos dos arquivos Markdown (DEV-067): regras de scripts/check-doc-links.mjs na imagem Node
# fixada, sem rede. Destino inexistente, âncora sem título e link para fora do repositório são recusados.
# Uso: scripts/check-doc-links.sh [DIRETÓRIO]   (padrão: a raiz deste repositório)
set -euo pipefail
cd "$(dirname "$0")/.."

NODE_IMAGE="node:24.21.0-bookworm-slim"
dir="$(cd "${1:-.}" && pwd)"
script="$PWD/scripts/check-doc-links.mjs"

docker run --rm --network none -v "$dir:/repo:ro" -v "$script:/check.mjs:ro" "$NODE_IMAGE" node /check.mjs /repo
