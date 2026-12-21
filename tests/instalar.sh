#!/bin/bash
# Corre las líneas de Mac/Linux y Codex de CORRE-ESTO.md, tal como se publican, en HOME aislados y con fallas reales.
# Necesita red, claude y codex. Uso: tests/instalar.sh
R="$(cd "$(dirname "$0")/.." && pwd)"; O=$(mktemp -d); G=musalabalpha/helix-spark
CL=$(command -v claude); CX=$(command -v codex); V=$(sed -n 's/^     G=.*; V=\(v[0-9.]*\); C=codex;.*/\1/p' "$R/CORRE-ESTO.md")
sed -n 's/^     \(G=.*; C="\${CLAUDE.*\)/\1/p' "$R/CORRE-ESTO.md" > "$O/claude.sh"; sed -n 's/^     \(G=.*; C=codex;.*\)/\1/p' "$R/CORRE-ESTO.md" > "$O/codex.sh"
[ -s "$O/claude.sh" ] && [ -s "$O/codex.sh" ] && [ -n "$V" ] || { echo "MAL no encontré las líneas en CORRE-ESTO.md"; exit 1; }
# caso: motor antes(nada|suelto|fijo) falla(no|sinred|etiqueta|sinprograma) espera(LISTO|FALLA) quedan(0|1) shell
P0="$PATH"; caso() (
  m=$1 k="$1-$2-$3-$6"; H="$O/con espacio $k"; mkdir -p "$H/p" "$H/.codex" "$H/thw"; echo mio > "$H/thw/memoria.md"
  [ $m = claude ] && b=$CL || b=$CX
  export HOME="$H" CODEX_HOME="$H/.codex" CLAUDE_CODE_EXECPATH="$CL"; unset CLAUDE_CONFIG_DIR; cd "$H/p"
  pon=install; [ $m = codex ] && pon=add
  case $2 in suelto) "$b" plugin marketplace add $G;; fijo) "$b" plugin marketplace add $G@$V;; esac >/dev/null 2>&1
  [ $2 = nada ] || "$b" plugin $pon thw@helix-spark >/dev/null 2>&1
  cp "$O/$m.sh" "$H/l.sh"
  case $3 in
    sinred) unset GIT_CONFIG_COUNT; export HTTPS_PROXY=http://127.0.0.1:9 HTTP_PROXY=http://127.0.0.1:9 https_proxy=http://127.0.0.1:9 ALL_PROXY=http://127.0.0.1:9 GIT_SSH_COMMAND=false;;
    etiqueta) sed "s/V=$V;/V=v9.9.9;/" "$O/$m.sh" > "$H/l.sh";;
    corte) # la red se cae justo después de quitar: el "add" real falla si ya hubo "remove"
      printf '#!/bin/sh\ncase "$*" in *"marketplace remove"*) : > "%s/cortado";; *"marketplace add"*) [ -f "%s/cortado" ] && exit 1;; esac\nexec "%s" "$@"\n' "$H" "$H" "$b" > "$H/prog"; chmod +x "$H/prog"
      export CLAUDE_CODE_EXECPATH="$H/prog"; sed "s|; C=codex;|; C='$H/prog';|" "$O/$m.sh" > "$H/l.sh";;
    singit) mkdir "$H/bin"; for x in sh cat env node mktemp uname; do ln -s "$(command -v $x)" "$H/bin/$x"; done; sh_=$(command -v $6); sed "s|; C=codex;|; C='$CX';|" "$O/$m.sh" > "$H/l.sh"; export PATH="$H/bin";;
    otracarpeta) export CLAUDE_CONFIG_DIR="$H/otra";;
    sinprograma) export CLAUDE_CODE_EXECPATH=/no/existe; sed 's/; C=codex;/; C=\/no\/existe;/' "$O/$m.sh" > "$H/l.sh";;
  esac
  "${sh_:-$6}" "$H/l.sh" > "$H/salida" 2>&1; PATH="$P0"
  s=$(grep -oE '^(LISTO|FALLA)=.*' "$H/salida"); n=$("$b" plugin list 2>/dev/null | grep 'thw@helix-spark' | grep -vc 'not installed')
  mal=""; case "$s" in $4=*) ;; *) mal="esperaba $4";; esac
  [ "$(printf '%s\n' "$s" | grep -c .)" = 1 ] || mal="$mal, no salió una sola frase"
  [ "$n" = "$5" ] || mal="$mal, plugin $n y esperaba $5"
  q=$("$b" plugin marketplace list 2>/dev/null | grep -c helix-spark); [ "$q" -gt 0 ] && q=1; [ "$q" = "$5" ] || mal="$mal, origen $q y esperaba $5"
  t=; [ $4 = FALLA ] && case $3 in sinred) t="Revisa tu internet";; etiqueta) t="ya no existe";; singit) t="Falta Git";; sinprograma) t="No encontré";; esac
  case "$s" in *"$t"*) ;; *) mal="$mal, esperaba la frase «$t»";; esac
  [ $3 = otracarpeta ] && { grep -q 'Read(~/thw' "$H/otra/settings.json" && [ ! -e "$H/.claude/settings.json" ] || mal="$mal, reglas en otra carpeta"; }
  [ $3 = corte ] && case "$s" in *"quedó a medias"*) ;; *) mal="$mal, no avisó que quedó a medias";; esac
  [ "$(cat "$H/thw/memoria.md")" = mio ] || mal="$mal, tocó ~/thw"
  [ $4 = FALLA ] && grep -q '^SKILL=' "$H/salida" && mal="$mal, mostró la bienvenida"
  [ $4 = LISTO ] && ! grep -q '^SKILL=' "$H/salida" && mal="$mal, faltó la bienvenida"
  if [ -n "$mal" ]; then echo "MAL $k: $mal | $s"; tail -5 "$H/salida" | cut -c1-200; else echo "ok  $k: $s"; fi
)
i=0; while read -r l; do i=$((i+1)); caso $l > "$O/r$i" & done <<F
claude nada no LISTO 1 bash
claude nada no LISTO 1 zsh
claude suelto no LISTO 1 bash
claude suelto no LISTO 1 zsh
claude fijo no LISTO 1 bash
claude nada sinred FALLA 0 bash
claude suelto sinred FALLA 1 bash
claude suelto sinred FALLA 1 zsh
claude fijo sinred LISTO 1 bash
claude suelto etiqueta FALLA 1 bash
claude fijo etiqueta FALLA 1 bash
claude suelto sinprograma FALLA 1 bash
claude suelto corte FALLA 0 bash
claude suelto singit FALLA 1 bash
claude suelto singit FALLA 1 zsh
codex suelto singit FALLA 1 bash
claude nada otracarpeta LISTO 1 bash
codex suelto corte FALLA 0 bash
codex nada no LISTO 1 bash
codex suelto no LISTO 1 bash
codex fijo no LISTO 1 bash
codex nada sinred FALLA 0 bash
codex suelto sinred FALLA 1 bash
codex suelto etiqueta FALLA 1 bash
codex suelto sinprograma FALLA 1 bash
F
wait; cat "$O"/r*; t=$(grep -h -c '^ok' "$O"/r* | paste -sd+ - | bc); echo "$t de $i"; [ "$t" = "$i" ] && rm -rf "$O" || { echo "registros en $O"; exit 1; }
