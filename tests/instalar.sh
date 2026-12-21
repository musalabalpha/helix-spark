#!/bin/bash
# Corre las dos líneas de CORRE-ESTO.md (bash y PowerShell), tal como se publican, con Claude y con Codex, en HOME aislados y con fallas reales.
# Necesita red, claude, codex y pwsh (en Mac prueba la lógica de PowerShell, no Windows). Uso: tests/instalar.sh
R="$(cd "$(dirname "$0")/.." && pwd)"; O=$(mktemp -d); G=musalabalpha/helix-spark
CL=$(command -v claude); CX=$(command -v codex); PW=$(command -v pwsh)
sed -n 's/^     \(G=.*\)/\1/p' "$R/CORRE-ESTO.md" > "$O/sh"; sed -n 's/^     \(\$G=.*\)/\1/p' "$R/CORRE-ESTO.md" > "$O/ps"
V=$(sed -n 's/.*; V=\(v[0-9.]*\);.*/\1/p' "$O/sh")
[ "$(grep -c . "$O/sh")" = 1 ] && [ "$(grep -c . "$O/ps")" = 1 ] && [ -n "$V" ] || { echo "MAL no encontré las dos líneas en CORRE-ESTO.md"; exit 1; }
# la frase que debe salir en cada falla: causa y qué hacer
frase() { case $1 in programa) echo "No encontré.*No cambié nada.*Actualiza";; git) echo "Falta Git.*No cambié nada.*git-scm.com";; red) echo "No pude bajar.*No cambié nada.*Revisa tu internet";; version) echo "ya no existe.*No cambié nada.*Copia el texto nuevo";; mac) echo "programa gratis de Apple.*No cambié nada.*cuadro que dice Instalar";; medias) echo "no terminó de instalarse.*siguen ahí.*pega el texto otra vez";; esac; }
# caso: motor antes(nada|suelto|fijo|vieja) falla espera(LISTO|programa|git|mac|red|version|medias) quedan(0|1, o plugin/origen) shell(bash|zsh|pwsh)
P0="$PATH"; caso() (
  m=$1 k="$1-$2-$3-$6"; H="$O/con espacio $k"; mkdir -p "$H/p" "$H/.codex" "$H/thw"; echo mio > "$H/thw/memoria.md"
  [ $m = claude ] && b=$CL || b=$CX
  export HOME="$H" CODEX_HOME="$H/.codex" CLAUDE_CODE_EXECPATH="$CL" CLAUDECODE=1; unset CLAUDE_CONFIG_DIR CODEX_THREAD_ID; cd "$H/p"
  [ $m = codex ] && { unset CLAUDECODE CLAUDE_CODE_EXECPATH; export CODEX_THREAD_ID=x; }
  pon=install; [ $m = codex ] && pon=add
  case $2 in suelto) "$b" plugin marketplace add $G;; fijo) "$b" plugin marketplace add $G@$V;; vieja) "$b" plugin marketplace add $G@v1.14.4;; esac >/dev/null 2>&1
  [ $2 = nada ] || "$b" plugin $pon thw@helix-spark >/dev/null 2>&1
  l="$H/l.sh"; f="$O/sh"; [ $6 = pwsh ] && { l="$H/l.ps1"; f="$O/ps"; }; cp "$f" "$l"
  mkdir "$H/bin"; [ $6 = pwsh ] && ln -s "$PW" "$H/bin/powershell"
  sh_=$(command -v $6); PB="$H/bin:$PATH"
  solo() { for x in sh cat env node mktemp uname dirname osascript find head; do ln -s "$(command -v $x)" "$H/bin/$x"; done; PB="$H/bin"; }
  prog() { [ $m = claude ] && export CLAUDE_CODE_EXECPATH="$1" || ln -s "$1" "$H/bin/codex"; }
  case $3 in
    sinred) unset GIT_CONFIG_COUNT; export HTTPS_PROXY=http://127.0.0.1:9 HTTP_PROXY=http://127.0.0.1:9 https_proxy=http://127.0.0.1:9 ALL_PROXY=http://127.0.0.1:9 GIT_SSH_COMMAND=false;;
    etiqueta) sed "s/$V/v9.9.9/" "$f" > "$l";;
    corte) # la red se cae justo después de quitar: el "add" real falla si ya hubo "remove"
      printf '#!/bin/sh\ncase "$*" in *"marketplace remove"*) : > "%s/cortado";; *"marketplace add"*) [ -f "%s/cortado" ] && exit 1;; esac\nexec "%s" "$@"\n' "$H" "$H" "$b" > "$H/prog"; chmod +x "$H/prog"; prog "$H/prog";;
    sinupdate|mentira) # el paso de actualizar falla, o instalar dice que sí y no instala nada
      c='*"plugin update"*) exit 1'; [ $3 = mentira ] && c='*"plugin install"*|*"plugin add"*|*"plugin update"*) exit 0'
      printf '#!/bin/sh\ncase "$*" in %s;; esac\nexec "%s" "$@"\n' "$c" "$b" > "$H/prog"; chmod +x "$H/prog"; prog "$H/prog";;
    singit) solo; prog "$b";;
    macsingit) # Mac sin herramientas de desarrollo: git existe, pero solo imprime un aviso y sale con 1
      solo; prog "$b"; printf '#!/bin/sh\necho "xcode-select: error: No developer tools were found" >&2; exit 1\n' > "$H/bin/git"; chmod +x "$H/bin/git";;
    gitroto) # git sale con 1 fuera de Mac: no debe hablar de un programa de Apple
      solo; prog "$b"; printf '#!/bin/sh\nexit 1\n' > "$H/bin/git"; chmod +x "$H/bin/git"; rm "$H/bin/uname"; printf '#!/bin/sh\necho Linux\n' > "$H/bin/uname"; chmod +x "$H/bin/uname";;
    otracarpeta) export CLAUDE_CONFIG_DIR="$H/otra";;
    sinprograma) solo; export CLAUDE_CODE_EXECPATH=/no/existe; sed 's|find /Applications|find /no|' "$f" > "$l";;
  esac
  PATH="$PB" "$sh_" "$l" > "$H/salida" 2>&1
  s=$(grep -oE '^(LISTO|FALLA)=.*' "$H/salida"); n=$("$b" plugin list 2>/dev/null | grep 'thw@helix-spark' | grep -vc 'not installed')
  mal=""; e="^FALLA=.*$(frase $4)"; [ $4 = LISTO ] && e="^LISTO="; printf '%s\n' "$s" | grep -q "$e" || mal="esperaba $4"
  [ "$(printf '%s\n' "$s" | grep -c .)" = 1 ] || mal="$mal, no salió una sola frase"
  [ "$n" = "${5%/*}" ] || mal="$mal, plugin $n y esperaba ${5%/*}"
  [ $4 != LISTO ] || "$b" plugin list 2>/dev/null | grep -A4 'thw@helix-spark' | grep -qF "${V#v}" || mal="$mal, no quedó en $V"
  q=$("$b" plugin marketplace list 2>/dev/null | grep -c helix-spark); [ "$q" -gt 0 ] && q=1; [ "$q" = "${5#*/}" ] || mal="$mal, origen $q y esperaba ${5#*/}"
  [ $3 = otracarpeta ] && { grep -q 'Read(~/thw' "$H/otra/settings.json" && [ ! -e "$H/.claude/settings.json" ] || mal="$mal, reglas en otra carpeta"; }
  if [ $m-$3-$4 = claude-no-LISTO ]; then # las dos reglas, una vez cada una, aunque se corra dos veces
    PATH="$PB" "$sh_" "$l" > "$H/salida2" 2>&1; grep -q 'ya estaban' "$H/salida2" || mal="$mal, la segunda vez no dijo «ya estaban»"
    for g in 'Read(~/thw/' 'cache/helix-spark/thw/'; do [ "$(grep -cF "$g" "$H/.claude/settings.json")" = 1 ] || mal="$mal, regla $g mal"; done
    [ -f "$H/.claude/settings.json.antes-de-thw" ] || mal="$mal, sin respaldo"
  fi
  [ "$(cat "$H/thw/memoria.md")" = mio ] || mal="$mal, tocó ~/thw"
  [ $4 != LISTO ] && grep -q '^SKILL=' "$H/salida" && mal="$mal, mostró la bienvenida"
  [ $4 = LISTO ] && ! grep -q '^SKILL=' "$H/salida" && mal="$mal, faltó la bienvenida"
  if [ -n "$mal" ]; then echo "MAL $k: $mal | $s"; tail -5 "$H/salida" | cut -c1-200; else echo "ok  $k: $s"; fi
)
i=0; while read -r l; do i=$((i+1)); caso $l > "$O/r$i" & [ $((i % 12)) = 0 ] && wait; done <<F
claude nada no LISTO 1 bash
claude suelto no LISTO 1 bash
claude fijo no LISTO 1 bash
claude suelto sinred red 1 bash
claude suelto etiqueta version 1 bash
claude suelto sinprograma programa 1 bash
claude suelto corte medias 0 bash
claude suelto singit git 1 bash
claude suelto macsingit mac 1 bash
claude nada no LISTO 1 zsh
claude suelto no LISTO 1 zsh
claude fijo no LISTO 1 zsh
claude suelto sinred red 1 zsh
claude suelto etiqueta version 1 zsh
claude suelto sinprograma programa 1 zsh
claude suelto corte medias 0 zsh
claude suelto singit git 1 zsh
claude suelto macsingit mac 1 zsh
claude nada sinred red 0 bash
claude fijo sinred LISTO 1 bash
claude fijo etiqueta version 1 bash
claude suelto gitroto red 1 bash
claude suelto gitroto red 1 zsh
codex suelto gitroto red 1 bash
claude vieja no LISTO 1 bash
claude vieja no LISTO 1 pwsh
codex vieja no LISTO 1 bash
codex vieja no LISTO 1 pwsh
claude nada sinupdate medias 1 bash
claude nada sinupdate medias 1 pwsh
claude nada mentira medias 0/1 bash
claude nada mentira medias 0/1 pwsh
codex nada mentira medias 0/1 bash
codex nada mentira medias 0/1 pwsh
claude nada singit git 0 bash
claude nada otracarpeta LISTO 1 bash
codex nada no LISTO 1 bash
codex suelto no LISTO 1 bash
codex fijo no LISTO 1 bash
codex nada sinred red 0 bash
codex suelto sinred red 1 bash
codex suelto etiqueta version 1 bash
codex suelto sinprograma programa 1 bash
codex suelto corte medias 0 bash
codex suelto singit git 1 bash
codex suelto macsingit mac 1 bash
claude nada no LISTO 1 pwsh
claude suelto no LISTO 1 pwsh
claude fijo no LISTO 1 pwsh
claude nada sinred red 0 pwsh
claude suelto sinred red 1 pwsh
claude suelto etiqueta version 1 pwsh
claude suelto sinprograma programa 1 pwsh
claude suelto corte medias 0 pwsh
claude suelto singit git 1 pwsh
codex nada no LISTO 1 pwsh
codex suelto no LISTO 1 pwsh
codex fijo no LISTO 1 pwsh
codex nada sinred red 0 pwsh
codex suelto sinred red 1 pwsh
codex suelto etiqueta version 1 pwsh
codex suelto sinprograma programa 1 pwsh
codex suelto corte medias 0 pwsh
codex suelto singit git 1 pwsh
F
wait; cat "$O"/r*; t=$(grep -h -c '^ok' "$O"/r* | paste -sd+ - | bc); echo "$t de $i"; [ "$t" = "$i" ] && rm -rf "$O" || { echo "registros en $O"; exit 1; }
