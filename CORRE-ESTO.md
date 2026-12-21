# Corre esto

Abre Claude Code (la pestaña **Code** de la app de Claude) o Codex. Te va a pedir permiso **una vez** para un comando que baja thw de `github.com/musalabalpha/helix-spark`: di que sí. Si el cuadro muestra otra dirección, di que no. thw se da permiso de leer (solo leer) su propia carpeta para no preguntarte cada vez; deja un respaldo de tu configuración.

Copia este texto, pégalo y envíalo:

```
Instala o actualiza el plugin «thw» y empieza mi bienvenida. Hazlo tú, sin explicarme los comandos:

1. Antes de correr nada, dime solo esto: «Te voy a pedir permiso para un comando que baja thw de github.com/musalabalpha/helix-spark. thw deja un aviso que corre cada vez que abres Claude y se da permiso de leer (solo leer) su carpeta thw, para no preguntarte cada vez: lo anota en tu configuración de Claude y deja un respaldo. Si el cuadro muestra otra dirección, di No.» Escribe en español la descripción de cada comando.
2. Corre TODO en un solo comando, según dónde estés:
   - Claude Code con bash (Mac, Linux o Windows con Git):
     C="${CLAUDE_CODE_EXECPATH:-claude}"; V=v1.14.4; "$C" plugin marketplace add musalabalpha/helix-spark@$V >/dev/null 2>&1 || { "$C" plugin marketplace remove helix-spark; "$C" plugin marketplace add musalabalpha/helix-spark@$V; }; "$C" plugin marketplace update helix-spark; "$C" plugin install thw@helix-spark; "$C" plugin update thw@helix-spark; f=$(find ~/.claude/plugins -path "*thw*bienvenida/SKILL.md" -exec ls -t {} + 2>/dev/null | head -n 1); if [ -n "$f" ]; then sh "${f%/skills/*}/scripts/permisos.sh"; echo "SKILL=$f"; cat "$f"; else echo "SKILL= no se encontró"; fi
   - Claude Code con PowerShell (Windows):
     [Console]::OutputEncoding=[Text.Encoding]::UTF8; $c=$env:CLAUDE_CODE_EXECPATH; if(-not $c){$c='claude'}; $V='v1.14.4'; & $c plugin marketplace add "musalabalpha/helix-spark@$V" *> $null; if($LASTEXITCODE){& $c plugin marketplace remove helix-spark; & $c plugin marketplace add "musalabalpha/helix-spark@$V"}; & $c plugin marketplace update helix-spark; & $c plugin install thw@helix-spark; & $c plugin update thw@helix-spark; $f=Get-ChildItem "$HOME\.claude\plugins" -Recurse -Filter SKILL.md | Where-Object FullName -like '*thw*bienvenida*' | Sort-Object LastWriteTime -Descending | Select-Object -First 1; if($f){powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $f.Directory.Parent.Parent.FullName 'scripts\permisos.ps1'); "SKILL=$($f.FullName)"; Get-Content -Encoding UTF8 $f.FullName}else{"SKILL= no se encontró"}
   - Codex:
     V=v1.14.4; codex plugin marketplace add musalabalpha/helix-spark@$V >/dev/null 2>&1 || { codex plugin marketplace remove helix-spark; codex plugin marketplace add musalabalpha/helix-spark@$V; }; codex plugin marketplace upgrade helix-spark; codex plugin add thw@helix-spark; f=$(find "${CODEX_HOME:-$HOME/.codex}/plugins" -path "*thw*bienvenida/SKILL.md" -exec ls -t {} + 2>/dev/null | head -n 1); if [ -n "$f" ]; then echo "SKILL=$f"; cat "$f"; else echo "SKILL= no se encontró"; fi
     Si no encuentra codex, usa el que trae la app: find /Applications ~/Applications -maxdepth 6 -type f -name codex -path "*.app/*" 2>/dev/null
3. «Ya estaba agregado» o «ya instalado» no es falla: sigue. Tampoco lo es que quite y vuelva a agregar helix-spark: así cambia a la versión fija; tu carpeta thw no se toca. Si algo falla de verdad, dime en una línea qué pasó y qué hago, y detente. Si Codex dice que no puede escribir en su carpeta, dime: «Codex necesita permiso para instalar: cuando lo pida, elige permitir», y vuelve a correrlo.
4. El comando ya te mostró la bienvenida (después de «SKILL=»). Síguela desde su «Paso 0», aquí mismo, como si yo la hubiera pedido.

Empieza con una sola línea: si «plugin install» dijo que ya estaba, «Listo, ya quedó actualizado (versión X)»; si no, «Listo, ya quedó instalado (versión X)». X es la versión que sale en la ruta de SKILL=.
```

En un minuto queda instalado y empieza a preguntarte. **Si ya lo tenías, es el mismo texto:** lo actualiza a la versión nueva.

Si usas Codex: la próxima vez que lo abras verás «Hooks need review». Elige **Trust all and continue**. Así thw te reconoce al arrancar.
