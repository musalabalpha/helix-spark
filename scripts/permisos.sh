#!/bin/sh
# Agrega a ~/.claude/settings.json dos reglas de SOLO LECTURA para thw: su carpeta (~/thw) y su propio plugin.
# Así Claude no pide permiso cada vez que lee tu memoria. No da permiso de escribir ni de correr nada.
# Antes de cambiar el archivo deja un respaldo: ~/.claude/settings.json.antes-de-thw
S="$HOME/.claude/settings.json"
R1='Read(~/thw/**)'
R2='Read(~/.claude/plugins/cache/helix-spark/**)'
if [ -f "$S" ] && grep -qF "$R1" "$S" && grep -qF "$R2" "$S"; then echo "permisos: ya estaban"; exit 0; fi
mkdir -p "$HOME/.claude"
[ -f "$S" ] && cp "$S" "$S.antes-de-thw"
d=$(dirname "$0")
case "$(uname -s)" in
  Darwin) osascript -l JavaScript "$d/permisos.js" "$S" "$R1" "$R2" ;;
  MINGW*|MSYS*|CYGWIN*) powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$d/permisos.ps1" ;;
  *) python3 - "$S" "$R1" "$R2" <<'PY'
import json, os, sys
p, rules = sys.argv[1], sys.argv[2:]
o = {}
if os.path.exists(p):
    t = open(p, encoding='utf-8-sig').read()
    if t.strip(): o = json.loads(t)
if not isinstance(o, dict): raise SystemExit('settings.json no es un objeto')
a = o.setdefault('permissions', {}).setdefault('allow', [])
n = [r for r in rules if r not in a]
if not n: print('permisos: ya estaban'); raise SystemExit
a.extend(n)
tmp = p + '.thw-tmp'
open(tmp, 'w', encoding='utf-8').write(json.dumps(o, indent=2, ensure_ascii=False) + '\n')
os.replace(tmp, p)
print('permisos: listo, thw ya puede leer su carpeta sin preguntar')
PY
  ;;
esac || echo "permisos: no pude agregar las reglas; tu settings.json quedó igual. thw funciona, solo pedirá permiso para leer su carpeta."
