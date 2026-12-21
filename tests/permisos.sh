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
need=['Read(~/thw/**)','Read(~/.claude/plugins/cache/helix-spark/thw/**)']
dup=len(a)!=len(set(a))
keep=True
if ini.strip().startswith('{'):
    i=json.loads(ini.lstrip('\ufeff'))
    keep=all(k in o for k in i) and all(x in a for x in (i.get('permissions',{}).get('allow') or []))
print('ok' if all(r in a for r in need) and not dup and keep else 'mal')
PY
)
  echo "$1 [$3]: $ok · $out"
}
for m in mac py ps; do
  caso "sin archivo" "" $m
  caso "con otras claves" '{"model":"sonnet","permissions":{"allow":["Bash(ls)"],"deny":["Read(./.env)"]},"enabledPlugins":{"x@y":true},"nombre":"José ñ"}' $m
  caso "ya estaban" '{"permissions":{"allow":["Read(~/thw/**)","Read(~/.claude/plugins/cache/helix-spark/thw/**)"]}}' $m
  caso "un solo allow" '{"permissions":{"allow":["Bash(ls)"]}}' $m
  caso "con BOM" $'\xef\xbb\xbf{"a":1}' $m
  caso "reglas solo en deny" '{"permissions":{"deny":["Read(~/thw/**)","Read(~/.claude/plugins/cache/helix-spark/thw/**)"]}}' $m
  caso "allow null" '{"permissions":{"allow":null},"x":1}' $m
done
# otra carpeta de configuración: las reglas caen ahí y no en ~/.claude
for m in mac py ps; do H="$W/otra-$m"; mkdir -p "$H/cfg"
  case $m in mac) HOME="$H" CLAUDE_CONFIG_DIR="$H/cfg" sh "$R/scripts/permisos.sh";; py) HOME="$H" CLAUDE_CONFIG_DIR="$H/cfg" sh -c 'uname(){ echo Linux; }; . "$0"' "$R/scripts/permisos.sh";; ps) HOME="$H" CLAUDE_CONFIG_DIR="$H/cfg" pwsh -NoProfile -File "$R/scripts/permisos.ps1";; esac >/dev/null
  grep -qF "Read(/$H/cfg/plugins/cache/helix-spark/thw/**)" "$H/cfg/settings.json" && [ ! -e "$H/.claude" ] && echo "otra carpeta [$m]: ok" || echo "otra carpeta [$m]: MAL"; done
# JSON roto: no se toca
for m in mac py ps; do H="$W/roto-$m"; mkdir -p "$H/.claude"; printf '{roto' > "$H/.claude/settings.json"
  case $m in mac) o=$(HOME="$H" sh "$R/scripts/permisos.sh" 2>/dev/null);; py) o=$(HOME="$H" sh -c 'uname(){ echo Linux; }; . "$0"' "$R/scripts/permisos.sh" 2>/dev/null);; ps) o=$(HOME="$H" pwsh -NoProfile -File "$R/scripts/permisos.ps1");; esac
  [ "$(cat "$H/.claude/settings.json")" = "{roto" ] && echo "json roto [$m]: intacto · $o" || echo "json roto [$m]: MAL"; done

corre() { case $1 in mac) HOME="$2" sh "$R/scripts/permisos.sh" 2>/dev/null;; py) HOME="$2" sh -c 'uname(){ echo Linux; }; . "$0"' "$R/scripts/permisos.sh" 2>/dev/null;; ps) HOME="$2" pwsh -NoProfile -File "$R/scripts/permisos.ps1";; esac; }
for m in mac py ps; do
  # UTF-16 (Bloc de notas): no se pierde nada
  H="$W/u16-$m"; mkdir -p "$H/.claude"; S="$H/.claude/settings.json"
  printf '{"model":"sonnet","env":{"K":"v"}}' | iconv -t UTF-16 > "$S"; o=$(corre $m "$H")
  python3 -c "import json,sys;t=open(sys.argv[1],'rb').read();e='utf-16' if t[:2] in (b'\xff\xfe',b'\xfe\xff') else 'utf-8-sig';d=json.loads(t.decode(e));print('utf16 [$m]:', 'ok' if d.get('model')=='sonnet' and d.get('env') else 'MAL', '·', sys.argv[2])" "$S" "$o"
  # permissions no es objeto: no se toca
  H="$W/pstr-$m"; mkdir -p "$H/.claude"; S="$H/.claude/settings.json"; printf '{"permissions":"x"}' > "$S"; o=$(corre $m "$H")
  [ "$(cat "$S")" = '{"permissions":"x"}' ] && echo "permissions string [$m]: intacto · $o" || echo "permissions string [$m]: MAL"
  [ $m = ps ] && continue  # en Windows los permisos los da la carpeta del usuario
  # modo 600 se conserva; respaldo con el mismo modo; segunda corrida no pisa el respaldo
  H="$W/modo-$m"; mkdir -p "$H/.claude"; S="$H/.claude/settings.json"; printf '{"a":1}' > "$S"; chmod 600 "$S"; corre $m "$H" >/dev/null
  printf '{"roto' > "$S.otro"; corre $m "$H" >/dev/null
  echo "modo [$m]: $(stat -f %Lp "$S") respaldo $(stat -f %Lp "$S.antes-de-thw") contenido-respaldo $(cat "$S.antes-de-thw")"
  # archivo nuevo queda 600
  H="$W/nuevo-$m"; mkdir -p "$H"; corre $m "$H" >/dev/null; echo "nuevo [$m]: $(stat -f %Lp "$H/.claude/settings.json")"
  # enlace (dotfiles): sigue siendo enlace y el destino recibe las reglas
  H="$W/link-$m"; mkdir -p "$H/.claude" "$H/dot"; printf '{"b":2}' > "$H/dot/real.json"; ln -s "$H/dot/real.json" "$H/.claude/settings.json"; corre $m "$H" >/dev/null
  [ -L "$H/.claude/settings.json" ] && grep -q 'thw/\*\*' "$H/dot/real.json" && echo "enlace [$m]: ok" || echo "enlace [$m]: MAL"
done
