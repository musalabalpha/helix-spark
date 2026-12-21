#!/bin/sh
# La versión fija de CORRE-ESTO.md y README.md debe ser la de plugin.json, y su etiqueta debe existir en GitHub.
# Correr antes de publicar una versión: tests/version-fija.sh
R="$(cd "$(dirname "$0")/.." && pwd)"
v=v$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' "$R/.claude-plugin/plugin.json")
m=0
for f in CORRE-ESTO.md README.md; do
  otras=$(grep -oE 'v[0-9]+\.[0-9]+\.[0-9]+' "$R/$f" | sort -u | grep -vx "$v")
  [ -n "$otras" ] && { echo "MAL $f tiene $otras; plugin.json dice $v"; m=1; }
done
grep -q "^ *G=.*; V=$v; " "$R/CORRE-ESTO.md" && grep -q "^ *\$G=.*; \$V='$v'; " "$R/CORRE-ESTO.md" || { echo "MAL CORRE-ESTO.md: falta V=$v en las 2 líneas"; m=1; }
git -C "$R" ls-remote --tags origin "refs/tags/$v" | grep -q . || { echo "MAL falta la etiqueta $v en GitHub (git tag -a $v && git push origin $v)"; m=1; }
[ $m = 0 ] && echo "ok: todo fijo en $v"; exit $m
