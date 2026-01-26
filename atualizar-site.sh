#!/bin/bash

# Script para atualizar o site no GitHub
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Adicionar alterações
git add index.html images

# Commit com mensagem (use argumento ou mensagem padrão)
if [ -z "$1" ]; then
  git commit -m "Atualiza site"
else
  git commit -m "$1"
fi

# Enviar para GitHub
git push

echo "✓ Site atualizado! Aguarde 1-2 minutos para ver as alterações em:"
echo "  https://lindagv.github.io/Linda-G.-Veiga/"
