# Corre esto

Abre Claude Code (la pestaña **Code** de la app de Claude) o Codex, copia este texto, pégalo y envíalo:

```
Instala o actualiza el plugin «thw» y empieza mi bienvenida. Hazlo tú, sin explicarme los comandos:

1. Si eres Claude Code, corre: "${CLAUDE_CODE_EXECPATH:-claude}" plugin marketplace add musalabalpha/helix-spark
   luego: "${CLAUDE_CODE_EXECPATH:-claude}" plugin marketplace update helix-spark
   y luego: "${CLAUDE_CODE_EXECPATH:-claude}" plugin install thw@helix-spark && "${CLAUDE_CODE_EXECPATH:-claude}" plugin update thw@helix-spark
2. Si eres Codex, corre: codex plugin marketplace add musalabalpha/helix-spark
   luego: codex plugin marketplace upgrade helix-spark
   y luego: codex plugin add thw@helix-spark
   Si no encuentra codex, usa el que trae la app: find /Applications ~/Applications -maxdepth 6 -type f -name codex -path "*.app/*" 2>/dev/null
3. Si un paso dice que ya estaba agregado o instalado, no es falla: sigue. Si un paso falla de verdad, dime en una línea qué pasó y cómo se arregla, y detente.
4. Si pasaron, busca el archivo con: find ~/.claude/plugins "${CODEX_HOME:-$HOME/.codex}/plugins" -path "*thw*bienvenida/SKILL.md" -exec ls -t {} + 2>/dev/null | head -n 1 (si hay varias versiones, sale la más nueva)
5. Lee ese archivo y síguelo desde su «Paso 0», aquí mismo, como si yo hubiera pedido la bienvenida.

Dime solo «Listo, ya quedó instalado» (o «actualizado») y empieza la bienvenida.
```

Te va a pedir permiso dos o tres veces para correr los comandos: di que sí. En un minuto queda instalado y empieza a preguntarte. **Si ya lo tenías, es el mismo texto:** lo actualiza a la versión nueva.

Si usas Codex: la próxima vez que lo abras verás «Hooks need review». Elige **Trust all and continue**. Así thw te reconoce al arrancar.
