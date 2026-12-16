#!/bin/bash

# Script para atualizar o site no GitHub
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Adicionar alterações
git add index.html images

# Se não houver nada para publicar, sair sem erro
if git diff --cached --quiet; then
  echo "Nada para publicar (sem alterações em index.html/images)."
  exit 0
fi

# Commit com mensagem (use argumento ou mensagem padrão)
if [ -z "${1:-}" ]; then
  git commit -m "Atualiza site"
else
  git commit -m "$1"
fi

# Enviar para GitHub
git push

echo "✓ Site atualizado! Aguarde 1-2 minutos para ver as alterações em:"
echo "  https://lindagv.github.io/Linda-G.-Veiga/"
