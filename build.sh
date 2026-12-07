#!/bin/sh
# Wraps the game source (a page fragment) into a standalone index.html.
src="${1:?usage: build.sh path/to/study-hall-war.html}"
{
  echo '<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover"><meta name="description" content="The stick-figure army battle from the back of your notebook. Parachute troops in, grab tanks and flatten the red fort. Play solo, on one screen or online."><link rel="icon" type="image/svg+xml" href="favicon.svg"><link rel="canonical" href="https://spencertownley-sys.github.io/study-hall-war/"><meta property="og:type" content="website"><meta property="og:site_name" content="Study Hall War"><meta property="og:title" content="Study Hall War"><meta property="og:description" content="The stick-figure army battle from the back of your notebook. Play solo, two on one screen, or online."><meta property="og:url" content="https://spencertownley-sys.github.io/study-hall-war/"><meta property="og:image" content="https://spencertownley-sys.github.io/study-hall-war/social.jpg"><meta property="og:image:width" content="1200"><meta property="og:image:height" content="630"><meta name="twitter:card" content="summary_large_image"><style>body{margin:0}img{max-width:100%}[hidden]{display:none!important}</style>'
  sed -n '1,/<\/style>/p' "$src"
  echo '</head><body>'
  sed '1,/<\/style>/d' "$src"
  echo '</body></html>'
} > "$(dirname "$0")/index.html"
