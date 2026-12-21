#!/bin/bash
# Prueba scripts/permisos.sh (osascript en Mac, python3) y permisos.ps1 (pwsh) sobre settings.json de ejemplo.
# Solo escribe en /tmp. Uso: tests/permisos.sh
set -u
R="$(cd "$(dirname "$0")/.." && pwd)"; W=$(mktemp -d /tmp/thw-permisos-XXXX); trap 'rm -rf "$W"' EXIT
f=0; n=0
caso() { # nombre, contenido inicial ("" = sin archivo), motor (mac|py|ps)
  n=$((n+1)); H="$W/$n"; mkdir -p "$H/.claude"; S="$H/.claude/settings.json"
  [ -n "$2" ] && printf '%s' "$2" > "$S"
  case "$3" in
    mac) out=$(HOME="$H" sh "$R/scripts/permisos.sh") ;;
    py)  out=$(HOME="$H" sh -c 'uname(){ echo Linux; }; . "$0"' "$R/scripts/permisos.sh") ;;
    ps)  out=$(HOME="$H" pwsh -NoProfile -File "$R/scripts/permisos.ps1") ;;
  esac
  ok=$(python3 - "$S" "$2" <<'PY'
import json,sys
p,ini=sys.argv[1],sys.argv[2]
try: o=json.load(open(p,encoding='utf-8-sig'))
except Exception as e: print('json-roto' if ini and not ini.startswith('{') and False else 'noparse'); raise SystemExit
a=o.get('permissions',{}).get('allow',[])
need=['Read(~/thw/**)','Read(~/.claude/plugins/cache/helix-spark/**)']
dup=len(a)!=len(set(a))
keep=True
if ini.strip().startswith('{'):
    i=json.loads(ini.lstrip('\ufeff'))
    keep=all(k in o for k in i) and all(x in a for x in i.get('permissions',{}).get('allow',[]))
print('ok' if all(r in a for r in need) and not dup and keep else 'mal')
PY
)
  echo "$1 [$3]: $ok · $out"
}
for m in mac py ps; do
  caso "sin archivo" "" $m
  caso "con otras claves" '{"model":"sonnet","permissions":{"allow":["Bash(ls)"],"deny":["Read(./.env)"]},"enabledPlugins":{"x@y":true},"nombre":"José ñ"}' $m
  caso "ya estaban" '{"permissions":{"allow":["Read(~/thw/**)","Read(~/.claude/plugins/cache/helix-spark/**)"]}}' $m
  caso "un solo allow" '{"permissions":{"allow":["Bash(ls)"]}}' $m
  caso "con BOM" $'\xef\xbb\xbf{"a":1}' $m
done
# JSON roto: no se toca
for m in mac py ps; do H="$W/roto-$m"; mkdir -p "$H/.claude"; printf '{roto' > "$H/.claude/settings.json"
  case $m in mac) o=$(HOME="$H" sh "$R/scripts/permisos.sh" 2>/dev/null);; py) o=$(HOME="$H" sh -c 'uname(){ echo Linux; }; . "$0"' "$R/scripts/permisos.sh" 2>/dev/null);; ps) o=$(HOME="$H" pwsh -NoProfile -File "$R/scripts/permisos.ps1");; esac
  [ "$(cat "$H/.claude/settings.json")" = "{roto" ] && echo "json roto [$m]: intacto · $o" || echo "json roto [$m]: MAL"; done
