#!/bin/sh
# Lista los skills que ya hay en esta computadora y que no son de thw.
# Solo lee. Salida: una línea por skill, separada por tabuladores:
#   origen<TAB>nombre<TAB>carpeta<TAB>descripción (primeros 200 caracteres)
# origen = personal (~/.claude/skills), proyecto (./.claude/skills) o plugin:<id>.
# Uso: sh skills-ajenos.sh [carpeta-del-proyecto]

proyecto="${1:-$PWD}"

uno() { # uno <origen> <archivo SKILL.md>
  f="$2"; d=$(dirname "$f")
  # Solo el frontmatter (entre los dos ---): el cuerpo puede traer líneas «name:» que no cuentan.
  fm=$(awk 'NR == 1 && /^---/ { e=1; next } e && /^---/ { exit } e' "$f")
  n=$(printf '%s\n' "$fm" | sed -n 's/^name:[[:space:]]*//p' | head -n 1 | tr -d '"'\''')
  [ -n "$n" ] || n=$(basename "$d")
  d=$(printf '%s' "$d" | tr -d '\000-\037')
  # Datos de terceros: nombre con caracteres seguros. Si no (p. ej. «Agent Cost Report»),
  # se usa el nombre de la carpeta; si tampoco sirve, se omite y se avisa.
  seguro() { case "$1" in .*|*[!A-Za-z0-9._-]*|'') return 1 ;; esac; }
  seguro "$n" || n=$(basename "$d")
  seguro "$n" || { echo "omitido (nombre con caracteres raros): $d" >&2; return 0; }
  # description en una línea, o en bloque YAML (description: > o |) con el texto abajo
  desc=$(printf '%s\n' "$fm" | awk '/^description:/ { sub(/^description:[[:space:]]*/,""); if ($0 !~ /^[>|]-?$/ && $0 != "") { print; exit } b=1; next }
              b && NF { sub(/^[[:space:]]+/,""); print; exit }' | tr -d '"' | tr '\000-\037' ' ' | cut -c1-200)
  printf '%s\t%s\t%s\t%s\n' "$1" "$n" "$d" "$desc"
}

for f in "$HOME"/.claude/skills/*/SKILL.md; do [ -f "$f" ] && uno personal "$f"; done
if [ "$proyecto" != "$HOME" ]; then
  for f in "$proyecto"/.claude/skills/*/SKILL.md; do [ -f "$f" ] && uno proyecto "$f"; done
fi

# Plugins activos (menos thw). Sin el comando claude, se omiten y se avisa.
if command -v claude >/dev/null 2>&1; then
  claude plugin list --json 2>/dev/null | awk '
    /"id":/          { id=$0; sub(/.*"id": *"/,"",id); sub(/".*/,"",id); on=0 }
    /"enabled": *true/ { on=1 }
    /"installPath":/ { p=$0; sub(/.*"installPath": *"/,"",p); sub(/".*/,"",p)
                       if (on && id !~ /^thw@/) print id "\t" p }' |
  while IFS="$(printf '\t')" read -r id p; do
    for f in "$p"/skills/*/SKILL.md; do [ -f "$f" ] && uno "plugin:$id" "$f"; done
  done
else
  echo "aviso: no encontré el comando claude; no revisé los plugins" >&2
fi
exit 0
