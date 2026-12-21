#!/bin/sh
# Agrega a ~/.claude/settings.json dos reglas de SOLO LECTURA para thw: su carpeta (~/thw) y su propio plugin.
# Así Claude no pide permiso cada vez que lee tu memoria. No da permiso de escribir ni de correr nada.
# Solo si hay que cambiar algo, antes deja un respaldo: ~/.claude/settings.json.antes-de-thw
# Si el archivo no se puede leer como JSON, no lo toca.
B="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"  # la misma carpeta de configuración que usa Claude
S="$B/settings.json"
R1='Read(~/thw/**)'
R2='Read(~/.claude/plugins/cache/helix-spark/thw/**)'
[ -n "$CLAUDE_CONFIG_DIR" ] && R2="Read(/$B/plugins/cache/helix-spark/thw/**)"  # ruta absoluta: empieza con //
d=$(dirname "$0")
case "$(uname -s)" in
  Darwin) osascript -l JavaScript "$d/permisos.js" "$S" "$R1" "$R2" ;;
  MINGW*|MSYS*|CYGWIN*) p="$d/permisos.ps1"; command -v cygpath >/dev/null 2>&1 && p=$(cygpath -w "$p")
    powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$p" ;;
  *) python3 - "$S" "$R1" "$R2" <<'PY'
import json, os, shutil, stat, sys
u, rules = sys.argv[1], sys.argv[2:]
p = os.path.realpath(u)  # si settings.json es un enlace, se escribe en su destino
o = {}
if os.path.exists(p):
    t = open(p, encoding='utf-8-sig').read()
    if t.strip(): o = json.loads(t)
if not isinstance(o, dict): raise SystemExit('settings.json no es un objeto')
perm = o.get('permissions', {})
if not isinstance(perm, dict): raise SystemExit('permissions no es un objeto')
a = perm.get('allow') or []
if not isinstance(a, list): raise SystemExit('permissions.allow no es una lista')
n = [r for r in rules if r not in a]
if not n: print('permisos: ya estaban'); raise SystemExit
perm['allow'] = a + n; o['permissions'] = perm
os.makedirs(os.path.dirname(p), exist_ok=True)
modo = 0o600
if os.path.exists(p):
    modo = stat.S_IMODE(os.stat(p).st_mode)
    shutil.copy2(p, u + '.antes-de-thw')
tmp = p + '.thw-tmp'
fd = os.open(tmp, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, modo)
with os.fdopen(fd, 'w', encoding='utf-8') as f: f.write(json.dumps(o, indent=2, ensure_ascii=False) + '\n')
os.chmod(tmp, modo)
os.replace(tmp, p)
print('permisos: listo, thw ya puede leer su carpeta sin preguntar')
PY
  ;;
esac || echo "permisos: no pude agregar las reglas; tu settings.json quedó igual. thw funciona, solo pedirá permiso para leer su carpeta."
