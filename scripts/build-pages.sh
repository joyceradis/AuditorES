#!/usr/bin/env bash
set -euo pipefail

destination=${1:?Informe o diretório de saída.}
mkdir -p -- "$destination"
if [[ -n "$(find "$destination" -mindepth 1 -maxdepth 1 -print -quit)" ]]; then
  echo "Use um diretório de saída vazio." >&2
  exit 1
fi

for page in \
  index.html \
  assets/public.css \
  assets/inter-latin.woff2 \
  assets/inter-OFL.txt \
  assets/municipios.css \
  assets/contratos.css \
  assets/municipio-nav.mjs \
  assets/municipios-catalogo.mjs \
  assets/marca.svg \
  assets/series-locales.mjs \
  assets/home.css \
  assets/home.mjs \
  assets/ficha-municipal.css \
  assets/indicadores-dados.mjs \
  assets/indicadores-consulta.mjs \
  assets/indicadores-series.mjs \
  assets/indicadores.mjs
do
  mkdir -p -- "$destination/$(dirname -- "$page")"
  install -m 644 -- "$page" "$destination/$page"
done

# URLs de versões anteriores ainda podem ser solicitadas por páginas em cache.
for par in atlas-data.mjs:indicadores-dados.mjs \
           atlas-query.mjs:indicadores-consulta.mjs \
           atlas-series.mjs:indicadores-series.mjs \
           atlas.mjs:indicadores.mjs \
           atlas.css:ficha-municipal.css
do
  cp -- "$destination/assets/${par#*:}" "$destination/assets/${par%%:*}"
done

python3 -m scripts.build_municipios "$destination"
