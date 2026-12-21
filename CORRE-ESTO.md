# Corre esto

Copia este texto, pégalo en la pestaña **Code** de la app de Claude (o en Codex) y envíalo:

```
Instala o actualiza el plugin «thw» y empieza mi bienvenida. Hazlo tú, sin explicarme los comandos:

1. Antes de correr nada, dime solo esto: «Voy a bajar thw de github.com/musalabalpha/helix-spark. Tarda uno o dos minutos. Te va a salir un cuadro de permiso: si al inicio dice musalabalpha/helix-spark, di que sí; si no, di que no. thw va a saludarte al abrir y, en Claude, anota en tu configuración un permiso para leer (solo leer) sus notas sin preguntarte cada vez; antes guarda un respaldo. Si ya lo tenías, se actualiza y tus notas no se tocan.» Escribe en español la descripción del comando.
2. Corre UN solo comando, tal cual y con tiempo máximo de 5 minutos:
   - Con bash (Mac, Linux o Windows con Git):
     G=musalabalpha/helix-spark; V=v1.14.5; if [ "$CLAUDECODE" ]; then C="${CLAUDE_CODE_EXECPATH:-claude}"; B="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"; I=install; else C=$(command -v codex || find /Applications ~/Applications -maxdepth 6 -type f -name codex -path "*.app/*" 2>/dev/null | head -1); B="${CODEX_HOME:-$HOME/.codex}"; I=add; fi; D="$B/plugins/cache/helix-spark/thw/${V#v}"; F="$D/skills/bienvenida/SKILL.md"; r=; origen() { o=$("$C" plugin marketplace add "$G@$V" 2>&1); }; if ! command -v "$C" >/dev/null; then r=programa; elif ! origen; then git ls-remote --exit-code -t "https://github.com/$G" "$V" >/dev/null 2>&1; case $? in 0) "$C" plugin marketplace remove helix-spark >/dev/null 2>&1; origen || r=medias;; 2) r=version;; 1|127) r=git;; *) r=red;; esac; fi; if [ -z "$r" ]; then o=$("$C" plugin $I thw@helix-spark 2>&1) && { [ $I = add ] || o=$("$C" plugin update thw@helix-spark 2>&1); } && [ -f "$F" ] || r=medias; fi; if [ "$r" ]; then echo "$o"; echo "FALLA=$r"; else [ $I = add ] || sh "$D/scripts/permisos.sh"; echo "LISTO=Listo, thw ya está instalado en la versión ${V#v}."; echo "SKILL=$F"; cat "$F"; fi
   - Con PowerShell (Windows sin Git Bash):
     $G='musalabalpha/helix-spark'; $V='v1.14.5'; [Console]::OutputEncoding=[Text.Encoding]::UTF8; if($env:CODEX_THREAD_ID){$c='codex'; $b=$env:CODEX_HOME; $n='.codex'; $i='add'}else{$c=$env:CLAUDE_CODE_EXECPATH; if(-not $c){$c='claude'}; $b=$env:CLAUDE_CONFIG_DIR; $n='.claude'; $i='install'}; if(-not $b){$b="$HOME\$n"}; $d="$b\plugins\cache\helix-spark\thw\$($V.Substring(1))"; $f="$d\skills\bienvenida\SKILL.md"; $r=''; function hay($x){Get-Command $x -ErrorAction SilentlyContinue}; function origen{$script:o=& $c plugin marketplace add "$G@$V" 2>&1 | ForEach-Object{"$_"}; $LASTEXITCODE -eq 0}; if(-not (hay $c)){$r='programa'}elseif(-not (origen)){if(-not (hay git)){$r='git'}else{git ls-remote --exit-code -t "https://github.com/$G" $V *> $null; if($LASTEXITCODE -eq 2){$r='version'}elseif($LASTEXITCODE){$r='red'}else{& $c plugin marketplace remove helix-spark *> $null; if(-not (origen)){$r='medias'}}}}; if(-not $r){$o=& $c plugin $i thw@helix-spark 2>&1 | ForEach-Object{"$_"}; $x=$LASTEXITCODE; if(-not $x -and $i -eq 'install'){$o=& $c plugin update thw@helix-spark 2>&1 | ForEach-Object{"$_"}; $x=$LASTEXITCODE}; if($x -or -not (Test-Path $f)){$r='medias'}}; if($r){$o; "FALLA=$r"}else{if($i -eq 'install'){powershell -NoProfile -ExecutionPolicy Bypass -File "$d\scripts\permisos.ps1"}; "LISTO=Listo, thw ya está instalado en la versión $($V.Substring(1))."; "SKILL=$f"; Get-Content -Encoding UTF8 $f}
3. Si sale «FALLA=», dime solo la frase que le toca y detente, sin intentar otra cosa:
   - programa: «No encontré la app con la que se instala thw. No cambié nada. Actualiza Claude (o Codex), ábrelo y pega el texto otra vez.»
   - git: «Falta Git, el programa gratis que baja thw. No cambié nada. Instálalo desde git-scm.com, cierra y abre la app y pega el texto otra vez.»
   - red: «No pude bajar thw de GitHub. No cambié nada. Revisa tu internet y pega el texto otra vez.»
   - version: «Esta versión de thw ya no existe. No cambié nada. Copia el texto nuevo de github.com/musalabalpha/helix-spark y pégalo.»
   - medias, o si el comando se corta sin decir «LISTO=» ni «FALLA=»: «thw quedó a medias. Tus notas están intactas. Pega el texto otra vez para reponerlo.»
   Si ya había fallado antes en esta plática, agrega: «Si vuelve a pasar, sigue el “Paso por paso” de github.com/musalabalpha/helix-spark.» Solo en Codex, si falló porque no puede escribir en su carpeta o no tiene red, dime antes: «Codex necesita permiso para instalar: cuando lo pida, elige permitir», y vuelve a correrlo una vez.
4. Si sale «LISTO=», empieza tu respuesta con esa frase tal cual, sin el «LISTO=», aunque ya lo tuviera. Solo en Codex, agrega: «La próxima vez que abras Codex verás “Hooks need review”: elige “Trust all and continue”.» Luego sigue la bienvenida que el comando mostró después de «SKILL=», desde su «Paso 0» y aquí mismo, como si yo la hubiera pedido.
```

## Qué va a pasar

1. Sale **un** cuadro de permiso. Al inicio debe decir `musalabalpha/helix-spark`. Si no lo dice, di que no.
2. Esperas uno o dos minutos.
3. Lees «Listo, thw ya está instalado» y empieza a preguntarte.

**Si ya lo tenías, es el mismo texto:** lo actualiza y tus notas no se tocan.

**Si algo falla,** te dice qué pasó y qué hacer. Si falla dos veces, sigue el «Paso por paso» del [README](README.md#instalar).

**El permiso de leer (solo en Claude):** thw puede leer (solo leer) su carpeta sin preguntarte cada vez. Guarda un respaldo de tu configuración, y lo puedes [quitar cuando quieras](README.md#quitar-thw).
