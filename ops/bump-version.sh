#!/usr/bin/env bash
# Sobe o ?v= do CSS/JS compartilhado em todo HTML de uma vez.
# O .htaccess segura css/js por 1 mês: depois de mexer em css/site.css,
# js/site.js ou js/data/*.js, rode isto antes do deploy.
#   ./ops/bump-version.sh            # usa a data de hoje (AAAAMMDD)
#   ./ops/bump-version.sh 20261201a  # token manual
set -euo pipefail
cd "$(dirname "$0")/.."
V="${1:-$(date +%Y%m%d)}"
files=$(grep -rlE '(css/site\.css|js/site\.js|js/data/(projects|minisites)\.js)\?v=' \
  --include='*.html' . | grep -v -e '^./apps/' -e node_modules || true)
for f in $files; do
  sed -i -E "s#(css/site\.css|js/site\.js|js/data/(projects|minisites)\.js)\?v=[A-Za-z0-9]+#\1?v=$V#g" "$f"
done
echo "?v=$V aplicado em: $(echo "$files" | wc -w) arquivos"
