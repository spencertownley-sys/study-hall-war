#!/bin/sh
# Wraps the game source (a page fragment) into a standalone index.html.
src="${1:?usage: build.sh path/to/study-hall-war.html}"
{
  echo '<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover"><style>body{margin:0}img{max-width:100%}[hidden]{display:none!important}</style>'
  sed -n '1,/<\/style>/p' "$src"
  echo '</head><body>'
  sed '1,/<\/style>/d' "$src"
  echo '</body></html>'
} > "$(dirname "$0")/index.html"
