---
name: setup
description: Úsalo la primera vez que instalas este plugin, o cuando quieras preparar tus herramientas para trabajar con The Helix Way — «prepárame la compu», «instala Obsidian», «quiero dictar en vez de escribir», «conecta Linear», «conecta Plane», «conecta Todoist», «instala extras», «setup». Crea tu carpeta ~/thw, deja Obsidian abierto en ella, instala una app de dictado y conecta tu gestor de tareas. Paso por paso y con tu «sí» antes de descargar o conectar algo. Frase para llamarlo: «prepara mis herramientas».
---

# setup

## Qué es

Prepara tu computadora para usar los skills de `thw`. Son cuatro piezas y cada una es opcional:

| Pieza | Para qué |
|---|---|
| Carpeta `~/thw` | Donde los skills guardan tu perfil, bitácora, planes y seguimiento. |
| Obsidian | Para ver y editar esa carpeta como un cuaderno. Gratis para uso personal. |
| Dictado | Para hablarle a Claude en vez de escribir. |
| Gestor de tareas (Linear, Plane o Todoist) | Para llevar tus proyectos y tareas, y que Claude los lea y los mueva. |

## Reglas

1. **Una pieza a la vez.** Antes de cada una di qué vas a hacer, qué se descarga y de dónde. Espera el «sí».
2. **Solo fuentes oficiales.** Las páginas de abajo, o Homebrew en Mac y winget en Windows. Nada de sitios de terceros.
3. **Nunca pidas contraseñas en el chat.** Las cuentas se crean y se inician en la app o en el navegador, por la persona.
4. **No muevas ni borres nada** de lo que ya tenga la persona. Si ya existe la carpeta o la app, dilo y sigue con la siguiente pieza.
5. Si un comando falla, di dónde, por qué y el arreglo. Si no hay arreglo seguro, deja el enlace de descarga para hacerlo a mano.
6. **Enseña mientras instalas.** Sigue `ensenanza.md` (en esta misma carpeta): una mini-lección en la espera de cada paso, el logro al terminarlo y, solo en lo difícil (el gestor, dos errores seguidos), la puerta a ayuda.

## Paso 0 · Revisar qué hay

Pregunta el sistema (Mac o Windows) o detéctalo. Revisa si ya existen `~/thw`, Obsidian, Wispr Flow, Handy y la conexión a un gestor (`claude mcp list` en Claude Code, `codex mcp list` en Codex). Enseña una tabla corta: ya está / falta.

Si esa lista ya trae un servidor de Linear, Plane o Todoist, el paso 4 se salta: ya está conectado. Si la persona pidió conectar otro de los tres, no lo saltes: haz el paso 4 con ese y pregunta con cuál se queda. Si la persona pidió «instala extras», ve directo al Paso 5.

**Skills que ya tiene.** Sigue `convivencia.md` (en esta misma carpeta): detecta los skills que hacen lo mismo que thw, recomienda el de thw y deja que la persona elija en cada uno; si ya decidió algunos (`~/thw/convivencia.md`), solo pregunta por los nuevos. Nunca borres un skill ajeno.

## Paso 1 · Carpeta ~/thw

Con «sí», crea la carpeta con el orden de The Helix Way. Los archivos base están en `estructura/` (esta misma carpeta del plugin): cópialos tal cual, sin llenarlos.

```
~/thw/
├── LEEME.md           (dónde vive cada cosa; de estructura/)
├── memoria.md         (de estructura/; la llena thw:bienvenida o thw:contexto)
├── memoria/           (detalle por tema)
├── memoria-archivo.md (con el título «# Memoria archivada»)
├── ontologia.md       (áreas → iniciativas → proyectos; de estructura/)
├── catalogo.md        (una ficha por pieza del método; de estructura/)
├── catalogo.html      (el mismo catálogo para verlo en el navegador; de estructura/)
├── tablero.md         (de estructura/; con gestor, solo dice «el tablero vive en <tu gestor>»)
├── registro.md        (Registro de Nivel, semáforo y permisos; de estructura/)
├── bitacora/          (sesiones y ciclos semanales; solo crece)
├── areas/
├── proyectos/         (una carpeta por proyecto)
├── biblioteca/        (indice.md de estructura/ y 7 carpetas: prompts, plantillas, marca-y-diseno, datos-publicos, estudios, normativa, lecturas)
├── pedidos/           (tus recetas guardadas con nombre)
├── aprendizajes/
├── reglas/            (las llena thw:bienvenida o thw:proyecto)
├── inbox/
├── archivo/
└── SEGUIMIENTO.md     (con el título «# Seguimiento»)
```

Si un archivo ya existe, no lo reemplaces. Para que la bitácora muestre que solo crece, ofrece una vez guardar la carpeta en git (`git init` dentro de `~/thw`) o en una carpeta con historial de versiones (iCloud, Drive, Dropbox); si dice que no, sigue.

### Paso 1b · Si ya tenías la carpeta con los nombres de antes

Si `~/thw` trae alguno de estos, propón moverlo (una tabla origen → destino y un solo «sí»). Solo mover, nunca borrar; si el destino ya existe, junta el contenido sin perder nada; anota cada movimiento en `~/thw/archivo/AAAA-MM-DD-movimientos.md`.

| Antes | Ahora |
|---|---|
| `perfil.md` | `memoria.md`: sus secciones van a «Quién soy» y «Reglas», cada línea con la fecha de hoy |
| `perfil/` | `memoria/` |
| `learnings/` | `aprendizajes/` |
| `recursos/` | `biblioteca/<tipo>/`, con su fila en `biblioteca/indice.md` |
| `prompts/` | `biblioteca/prompts/` |
| `planes/AAAA-MM-DD-<nombre>.md` de un proyecto | `proyectos/<nombre>/proyecto.md` |
| `planes/areas.md` | una sección por área en `ontologia.md` y `areas/<área>/area.md` |
| otros archivos de `planes/` (planes, decisiones) | la carpeta de su proyecto; si no tiene, `inbox/` |
| `revisiones/AAAA-MM-DD.md` | `bitacora/AAAA-MM-DD-ciclo.md` |
| `semaforo.md` | sección 2 de `registro.md` |

Luego crea lo que falte del Paso 1. Las carpetas viejas que queden vacías se dejan; la persona las quita si quiere.

## Paso 2 · Obsidian

- Mac: `brew install --cask obsidian` si hay Homebrew; si no, https://obsidian.md/download
- Windows: `winget install Obsidian.Obsidian`; si no hay winget, https://obsidian.md/download

Después, la persona abre Obsidian → «Open folder as vault» → elige `~/thw`. Dile exactamente dónde dar click. No configures plugins de Obsidian.

## Paso 3 · Dictado

Pregunta cuál quiere. Una pregunta, dos opciones:

| | Wispr Flow | Handy |
|---|---|---|
| Costo | Plan gratis con límite semanal; después de pago | Gratis, código abierto |
| Dónde corre | En la nube | En tu computadora, sin internet |
| Instalar en Mac | `brew install --cask wispr-flow` | `brew install --cask handy` |
| Instalar en Windows | https://wisprflow.ai | https://handy.computer |

Al terminar, la persona abre la app, da los permisos de micrófono y accesibilidad que pide el sistema y prueba dictando una frase en esta conversación.

## Paso 4 · Gestor de tareas

Pregunta cuál quiere. Una pregunta, estas opciones y «ninguno por ahora». Si ya usa uno de los tres, recomienda ese. Uno solo: con dos, nadie sabe cuál está al día.

| | Linear | Plane | Todoist |
|---|---|---|---|
| Para quién | Varios proyectos con estados | Lo mismo, con código abierto | Una lista de pendientes personal |
| Plan gratis | 250 tareas activas | 12 personas | 5 proyectos personales |
| Crear cuenta | https://linear.app | https://plane.so | https://todoist.com |
| Nombre | `linear` | `plane` | `todoist` |
| Dirección | `https://mcp.linear.app/mcp` | `https://mcp.plane.so/http/mcp` | `https://ai.todoist.net/mcp` |

1. La persona crea su cuenta gratis en el navegador, no aquí.
2. Con «sí», conéctalo con el nombre y la dirección de la tabla, según la app donde corres:
   - **Claude Code:** `"${CLAUDE_CODE_EXECPATH:-claude}" mcp add --transport http --scope user <nombre> <dirección>`. Después la persona abre una conversación nueva, escribe `/mcp` y autoriza en el navegador.
   - **Codex:** `codex mcp add <nombre> --url <dirección>` y luego `codex mcp login <nombre>`, que abre el navegador para autorizar. Después, conversación nueva.
3. Dile en una línea qué va a ver: «se abre tu navegador; da click en Autorizar». En Plane también elige su espacio de trabajo.
4. Prueba: pide «lista mis proyectos de <gestor>». Si responde, quedó. Si no, intenta un arreglo; si el segundo intento también falla, ofrece la puerta a ayuda de `ensenanza.md`.
5. Con «sí», anota cuál eligió en «Mi gestor» de `~/thw/reglas/tareas.md`. Si el archivo no existe y hay un `~/thw/reglas/linear.md` de antes, copia ese como `tareas.md`, añade la línea «Mi gestor» y no borres el viejo; si no hay ninguno, cópialo de `../proyecto/reglas/`.
6. Si cambió de gestor: lo que tenía en el anterior no se mueve solo; pregunta antes de copiar algo. Si sus números pasan el tope gratis del nuevo (`../proyecto/gestores.md`), dilo.

Si pide otro gestor (Notion, Trello, Asana), di que thw todavía no lo maneja y sigue con sus archivos en `~/thw`. Si tiene Plane en su propio servidor, esta dirección no le sirve: la guía es https://developers.plane.so/dev-tools/mcp-server.

Para qué sirve después: `thw:aterrizar` puede crear los pasos del plan como tareas, siempre con tu «sí».

## Paso 5 · Extras (opcional)

Plugins de otros autores que le suman cosas a thw. Ofrécelos al final, o cuando la persona diga «instala extras». Enseña la lista numerada con una línea de para qué sirve cada uno, recomienda 1 o 2 según su perfil y deja que elija varios o ninguno.

| # | Extra | Para qué | Antes de instalar |
|---|---|---|---|
| 1 | impeccable | Pulir y revisar el diseño de páginas y presentaciones | — |
| 2 | frontend-design | Páginas y pantallas con mejor diseño | — |
| 3 | ui-ux-pro-max | Guías de diseño de interfaces | — |
| 4 | playwright | Que la IA use un navegador: abrir páginas, llenar formularios, tomar capturas | — |
| 5 | documentos | Leer y crear PDF, Word, Excel y PowerPoint | — |
| 6 | skill-creator | Hacer tus propios skills | — |
| 7 | claude-mem | Que la IA recuerde tus conversaciones pasadas | Deja un proceso corriendo y guarda tus conversaciones en tu computadora |
| 8 | firecrawl | Leer páginas web difíciles | Pide cuenta y llave de Firecrawl; después del cupo gratis, cobra |
| 9 | superpowers | Para quien ya programa: planes, pruebas y revisión de código | — |
| 10 | agent-reach | Que la IA lea internet: buscar en la web, YouTube, GitHub | Gratis. Tus búsquedas pasan por servicios de terceros (Exa, Jina). Se instala para todas las IAs que tengas en la computadora |

Con su «sí», instala cada uno con dos comandos. **Claude Code:** `"${CLAUDE_CODE_EXECPATH:-claude}" plugin marketplace add <repo>` y luego `"${CLAUDE_CODE_EXECPATH:-claude}" plugin install <id>`. **Codex:** `codex plugin marketplace add <repo>` y luego `codex plugin add <id>`. Si el repo ya estaba agregado, salta el primer comando. Usa solo estos comandos (agent-reach tiene los suyos, abajo): no busques otra vía (npm, npx, copiar archivos a mano). La descarga puede tardar hasta 5 minutos (impeccable es grande): avisa «esto tarda unos minutos» y espera. Si falla, di en una línea qué pasó y detente.

| Extra | repo | id |
|---|---|---|
| impeccable | pbakaus/impeccable | impeccable@impeccable |
| frontend-design, playwright, skill-creator, firecrawl, superpowers | anthropics/claude-plugins-official | <extra>@claude-plugins-official |
| ui-ux-pro-max | nextlevelbuilder/ui-ux-pro-max-skill | ui-ux-pro-max@ui-ux-pro-max-skill |
| documentos | anthropics/skills | document-skills@anthropic-agent-skills |
| claude-mem | thedotmack/claude-mem | Claude Code: claude-mem@thedotmack · Codex: claude-mem@claude-mem-local |

**agent-reach** no es plugin: es un programa que se instala con `uv`. Si `agent-reach version` ya responde, salta al paso 5. Si no, con su «sí», corre estos comandos en orden, sin cambiar la versión ni la huella:

1. Si `uv --version` falla: avisa «instalo uv, un programa chico que instala herramientas; no pide contraseña» y corre `curl -LsSf https://astral.sh/uv/install.sh | sh` (Windows: `powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"`).
2. Descarga y revisa la huella (si no coincide, NO instales: di en una línea que el archivo no es el esperado y detente). Mac: `curl -fsSL -o /tmp/agent-reach.zip https://github.com/Panniantong/Agent-Reach/releases/download/v1.6.2/agent-reach.zip && shasum -a 256 /tmp/agent-reach.zip`. Windows: `Invoke-WebRequest https://github.com/Panniantong/Agent-Reach/releases/download/v1.6.2/agent-reach.zip -OutFile $env:TEMP\agent-reach.zip; Get-FileHash $env:TEMP\agent-reach.zip`. Debe dar `f68440550018764d935317437e404c091fa54db789d5b87c0ea80968393edd92`.
3. `uv tool install /tmp/agent-reach.zip` (Windows: `uv tool install $env:TEMP\agent-reach.zip`). Si después `agent-reach` no se encuentra: `uv tool update-shell` y abre una terminal nueva.
4. `agent-reach setup`. Su reporte sale en JSON con notas en chino: explícalo en español en 3 líneas, sin pegarlo.
5. `agent-reach remove bilibili` (canal que no usamos; menos permisos, menos riesgo).

Nunca lo instales desde PyPI ni con `pip install agent-reach`: ese paquete es de otra persona. No corras `agent-reach add` de canales con cuenta (reddit, linkedin, xiaohongshu, boss) ni `login`: copian la sesión de tu navegador. Si la persona los pide, explica eso y espera otro «sí». Prueba: pide «busca en YouTube un video de <tema> y resúmelo».

Al terminar, dile en una línea: se usan desde una conversación nueva y se piden con palabras («revisa el diseño de esta página», «abre esta página y llena el formulario»). En Codex, si instaló impeccable, claude-mem o superpowers, al reabrir verá «Hooks need review»: que elija «Trust all and continue».

## Cierre

Enseña la tabla del Paso 0 actualizada (ya está / falta) y la siguiente acción: `thw:bienvenida` si todavía no tienes perfil; si ya lo tienes, el siguiente paso de `~/thw/progreso.md`.

## Aprendizajes

Al arrancar, lee `~/thw/aprendizajes/setup.md` si existe. Si algo falló o la persona corrigió un paso, con su «sí» añade:

```
## AAAA-MM-DD · título corto
- Qué pasó: qué se pidió y qué salió
- Qué aprendimos: qué funcionó o qué falló
- Qué cambia: qué hacer distinto la próxima vez (una línea)
```

Nunca anota contraseñas, correos ni datos de cuentas.
