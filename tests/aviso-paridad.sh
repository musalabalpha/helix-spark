#!/bin/bash
# Compara hooks/aviso.sh con hooks/aviso.ps1 en escenarios armados: deben imprimir exactamente lo mismo.
# Uso: tests/aviso-paridad.sh   (necesita pwsh; en Mac: brew install powershell)
# Solo escribe en una carpeta temporal; no toca ~/thw.
set -u
R="$(cd "$(dirname "$0")/.." && pwd)"
W=$(mktemp -d /tmp/thw-paridad-XXXX)
trap 'rm -rf "$W"' EXIT
command -v pwsh >/dev/null || { echo "falta pwsh"; exit 2; }
fallas=0; n=0

# Arma un plugin y un HOME limpios para cada escenario.
nuevo() {
  P="$W/$1/plugin"; H="$W/$1/home"; T="$H/thw"
  mkdir -p "$P/hooks" "$H"
  cp "$R/hooks/aviso.sh" "$R/hooks/aviso.ps1" "$R/hooks/reglas.md" "$P/hooks/"
}
viejo() { touch -t "$(date -v-"$2"d +%Y%m%d%H%M)" "$1"; }
corre() {
  n=$((n+1))
  a=$(cd /; HOME="$H" sh "$P/hooks/aviso.sh"; echo "rc=$?")
  b=$(cd /; HOME="$H" pwsh -NoProfile -File "$P/hooks/aviso.ps1"; echo "rc=$?")
  if [ "$a" = "$b" ]; then echo "ok   $1"; else
    echo "FALLA $1"; diff <(printf '%s\n' "$a") <(printf '%s\n' "$b") | head -20; fallas=$((fallas+1)); fi
}

nuevo sin-carpeta; corre "sin ~/thw"

nuevo plantilla; mkdir -p "$T"; printf '# Memoria\n\n<!-- llena esto -->\n' > "$T/memoria.md"; corre "memoria vacía (plantilla)"

nuevo no-guardar; mkdir -p "$T"; touch "$P/.no-guardar"; corre "dijo no guardar"

nuevo paso1; mkdir -p "$T"
printf '# Quién soy\nMe llamo Ana, uso Windows.\n' > "$T/memoria.md"
printf '## Siguientes pasos\n- [x] Paso 1 hecho\n- [ ] Pide «buenos días» mañana; ¿te sirvió? (5 min) $rm -rf ~ <script>\n## Ajustes\n' > "$T/progreso.md"
printf '| # | skill | origen | decisión |  |\n|---|---|---|---|---|\n| 1 | buenos-dias | x | usar thw | |\n| 2 | mal nombre!; rm | x | usar thw | |\n| 3 | contexto | x | quedarme con el mío | |\n| 4 | otro | x | inventada | |\n' > "$T/convivencia.md"
corre "paso 1 pendiente + convivencia"

nuevo paso2-viejo; mkdir -p "$T"
printf 'Ana.\n' > "$T/memoria.md"
printf '## Siguientes pasos\n- [x] uno\n- [x] dos\n- [ ] tres\n' > "$T/progreso.md"; viejo "$T/progreso.md" 5
corre "paso 2 marcado, 5 días sin avanzar"

nuevo despues; mkdir -p "$T"
printf 'Ana.\n' > "$T/memoria.md"
printf '## Siguientes pasos\n- [x] uno\n- [x] dos\n## Después\n- [ ] Arma tu contexto\n' > "$T/progreso.md"
corre "ruta corta: Después pendiente"

nuevo despues-no; mkdir -p "$T"
printf 'Ana.\n' > "$T/memoria.md"
printf '## Siguientes pasos\n- [x] uno\n## Después\n- [ ] Arma tu contexto\n## Ajustes\n- Después: no 2026-12-01\n' > "$T/progreso.md"
viejo "$T/progreso.md" 10
corre "Después rechazado, 10 días: ruta completa"

nuevo perfil-largo; mkdir -p "$T"
{ echo "# Perfil"; for i in $(seq 1 400); do echo "Línea $i con acentos: áéíóú ñ «»"; done; } > "$T/perfil.md"
corre "perfil.md viejo y de más de 4000 bytes"

nuevo semanal; mkdir -p "$T/reglas" "$T/bitacora"
printf 'Ana.\n' > "$T/memoria.md"; viejo "$T/memoria.md" 10
printf '## Siguientes pasos\n- [x] uno\n- [x] dos\n' > "$T/progreso.md"
corre "revisión semanal vencida"

nuevo semanal-reciente; mkdir -p "$T/reglas" "$T/bitacora"
printf 'Ana.\n' > "$T/memoria.md"; viejo "$T/memoria.md" 10
printf '## Siguientes pasos\n- [x] uno\n' > "$T/progreso.md"
echo x > "$T/bitacora/2026-12-18-ciclo.md"
corre "revisión semanal reciente (no avisa)"

nuevo crlf; mkdir -p "$T"
printf 'Ana.\r\n' > "$T/memoria.md"
printf '## Siguientes pasos\r\n- [x] uno\r\n- [ ] dos\r\n' > "$T/progreso.md"
corre "archivos con fin de línea de Windows"

nuevo bom; mkdir -p "$T"
printf '\357\273\277# Memoria\n\n<!-- llena esto -->\n' > "$T/memoria.md"
corre "plantilla con BOM (cuenta como vacía)"

nuevo bom-progreso; mkdir -p "$T"
printf 'Ana.\n' > "$T/memoria.md"
printf '\357\273\277## Siguientes pasos\n- [x] uno\n- [ ] dos\n' > "$T/progreso.md"
corre "progreso.md con BOM"

echo "$((n-fallas)) de $n iguales"
[ "$fallas" -eq 0 ]
