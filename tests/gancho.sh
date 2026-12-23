#!/bin/bash
# Corre los comandos de hooks.json, tal como se publican, en cada shell que los usa: deben imprimir lo mismo que aviso.sh.
# Uso: tests/gancho.sh   (necesita dash y pwsh; PowerShell aquí solo revisa que el comando se pueda leer: el .cmd solo corre en Windows)
set -u
R="$(cd "$(dirname "$0")/.." && pwd)"
W=$(mktemp -d /tmp/thw-gancho-XXXX); trap 'rm -rf "$W"' EXIT
export HOME="$W" CLAUDE_PLUGIN_ROOT="$W/con espacio"
mkdir "$CLAUDE_PLUGIN_ROOT"; cp -R "$R/hooks" "$CLAUDE_PLUGIN_ROOT/"
campo() { python3 -c 'import json,sys;print(json.load(open(sys.argv[1]))["hooks"]["SessionStart"][0]["hooks"][0][sys.argv[2]])' "$R/hooks/hooks.json" "$1"; }
C=$(campo command); CW=$(campo commandWindows)
[ -n "$C" ] && [ -n "$CW" ] || { echo "FALLA falta command o commandWindows en hooks.json"; exit 1; }
espera=$(sh "$R/hooks/aviso.sh"); fallas=0
[ -n "$espera" ] || { echo "FALLA aviso.sh no imprime nada"; exit 1; }
rev() { if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FALLA $1: $2" | head -5; fallas=1; fi; }
cd /
for s in sh bash dash zsh; do rev "command en $s" "$($s -c "$C" 2>&1)" "$espera"; done
rev "directo" "$("$CLAUDE_PLUGIN_ROOT/hooks/run-hook.cmd" aviso 2>&1)" "$espera"
lee() { C="$1" pwsh -NoProfile -c '$e=$null;[void][Management.Automation.Language.Parser]::ParseInput($env:C,[ref]$null,[ref]$e);$e.Count'; }
rev "PowerShell lee command" "$(lee "$C")" 0
rev "PowerShell lee commandWindows" "$(lee "$CW")" 0
exit $fallas
