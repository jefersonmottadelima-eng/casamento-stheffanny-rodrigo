#!/usr/bin/env bash
set -e

cd /c/Users/jefmo/casamento-deploy

echo ">> Criando o repositorio e enviando os arquivos..."
gh repo create casamento-stheffanny-rodrigo --public --source=. --remote=origin --push

echo ">> Ligando o GitHub Pages..."
gh api -X POST repos/jefersonmottadelima-eng/casamento-stheffanny-rodrigo/pages \
  -f "source[branch]=main" -f "source[path]=/" || true

echo ""
echo "=================================================="
echo " PRONTO! O site estara no ar em 1-2 minutos aqui:"
echo " https://jefersonmottadelima-eng.github.io/casamento-stheffanny-rodrigo/"
echo "=================================================="
