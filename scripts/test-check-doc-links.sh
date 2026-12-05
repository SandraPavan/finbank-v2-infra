#!/usr/bin/env bash
# Teste do scripts/check-doc-links.sh (DEV-067): aprova os documentos versionados e recusa, em pastas temporárias, um
# link para arquivo inexistente, um link para fora do repositório e uma âncora sem título. Requer Docker e a imagem fixada.
# Uso: scripts/test-check-doc-links.sh
set -euo pipefail
cd "$(dirname "$0")/.."

CHECK="$PWD/scripts/check-doc-links.sh"
failures=0
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

echo "caso válido: documentos versionados"
if ! "$CHECK" >/dev/null 2>&1; then
  echo "FALHOU: os documentos versionados deveriam ser aprovados" >&2
  failures=$((failures + 1))
fi

# Cria uma pasta com um guia mínimo válido e acrescenta a linha dada; espera recusa.
refuse() {
  local name="$1" line="$2" case_dir="$work/$1"
  mkdir -p "$case_dir/docs"
  printf '# Título\n\n## Seção um\n\n[Seção](#seção-um) e [índice](indice.md).\n\n%s\n' "$line" > "$case_dir/docs/guia.md"
  printf '# Índice\n\n[Guia](guia.md#seção-um)\n' > "$case_dir/docs/indice.md"
  local reason
  if reason="$("$CHECK" "$case_dir" 2>&1 >/dev/null)"; then
    echo "FALHOU: o caso '$name' deveria ser recusado" >&2
    failures=$((failures + 1))
  else
    echo "recusado como esperado: $name ($(grep -m1 'erro' <<<"$reason" | cut -c1-110))"
  fi
}

refuse link-quebrado "[Falta](nao-existe.md)"
refuse fora-do-repositorio "[Outro](../../outro-repositorio/README.md)"
refuse ancora-inexistente "[Âncora](indice.md#nao-existe)"

# O guia mínimo, sem a linha a mais, precisa passar: garante que as recusas vêm só da linha acrescentada.
mkdir -p "$work/valido/docs"
# shellcheck disable=SC2016 # o trecho entre crases é Markdown literal, não expansão do shell
printf '# Título\n\n## Seção um\n\n[Seção](#seção-um) e [índice](indice.md).\n\n`[código](ignorado.md)`\n' > "$work/valido/docs/guia.md"
printf '# Índice\n\n[Guia](guia.md#seção-um)\n' > "$work/valido/docs/indice.md"
echo "caso válido: guia mínimo"
if ! "$CHECK" "$work/valido" >/dev/null 2>&1; then
  echo "FALHOU: o guia mínimo deveria ser aprovado" >&2
  failures=$((failures + 1))
fi

if (( failures > 0 )); then
  echo "$failures caso(s) falharam" >&2
  exit 1
fi
echo "teste do check-doc-links concluído"
