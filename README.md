# helix-spark

Plugin de Claude Code con **The Helix Way para uso personal**: 29 skills para pedir bien, decidir, aterrizar, presentar, cerrar el día y revisar si lo que hiciste sirvió.

## Instalar

**La forma corta:** abre [CORRE-ESTO.md](CORRE-ESTO.md), copia el texto y pégalo en la pestaña **Code** de la app de Claude (o en Codex). Puede salir un cuadro de permiso que dice `musalabalpha/helix-spark`: si copiaste el texto de esa página, di que sí. Si no sale, también está bien. Tarda uno o dos minutos y empieza tu bienvenida.

**Paso por paso:**

1. Abre Claude Code (la pestaña **Code** de la app de Claude, o `claude` en la terminal).
2. Escribe este comando y envíalo:

   ```
   /plugin marketplace add musalabalpha/helix-spark@v1.15.1
   ```

3. Escribe este otro y envíalo:

   ```
   /plugin install thw@helix-spark
   ```

4. Abre una conversación nueva y escribe «bienvenida». Claude te hace cinco preguntas cortas para conocerte, hace contigo una tarea real tuya, arma tu perfil y te deja tu siguiente paso para mañana. Tarda unos 15 minutos. Si quieres seguir, armas con Claude tu propia presentación de The Helix Way (unos 10 minutos) y de paso aprendes a hacer presentaciones. Más adelante te ofrece un recorrido opcional de unos 30 minutos, que se puede partir en dos.

Si `/plugin` no responde en tu app, abre la Terminal (en Windows, PowerShell) y usa `claude plugin marketplace add musalabalpha/helix-spark@v1.15.1` y luego `claude plugin install thw@helix-spark`. Si la terminal no conoce `claude`, usa la forma corta: no lo necesita.

thw se baja con Git, un programa gratis. Si te dice que falta: en Mac, acepta el cuadro «Instalar»; en Windows, bájalo de [git-scm.com](https://git-scm.com) y deja todas las opciones como vienen. Luego cierra y abre la app.

¿Nada funcionó? Cuéntalo en [Issues](https://github.com/musalabalpha/helix-spark/issues) con la frase que te salió. Es una página pública: no pongas datos tuyos.

**En Codex** (terminal o app): `codex plugin marketplace add musalabalpha/helix-spark@v1.15.1` y luego `codex plugin add thw@helix-spark`. Al reabrir Codex, en «Hooks need review» elige «Trust all and continue» (así thw te reconoce al arrancar). Se usa igual que en Claude: escribe «bienvenida». O pega el texto de [CORRE-ESTO.md](CORRE-ESTO.md): es el mismo para Claude y Codex.

### Actualizar

Vuelve a pegar el texto de [CORRE-ESTO.md](CORRE-ESTO.md): instala la versión que ahí aparece (hoy v1.15.1) y te dice cuál quedó. A mano: `/plugin marketplace remove helix-spark` y luego los pasos 2 y 3 de arriba.

### Qué versión tengo

Pídele a Claude: «lee `~/.claude/plugins/installed_plugins.json` y dime qué versión de thw tengo». En Codex: «corre `codex plugin list` y dime qué versión de thw tengo».

### Quitar thw

1. Escribe `/plugin uninstall thw@helix-spark`. En Codex, en la terminal: `codex plugin remove thw@helix-spark`.
2. Solo en Claude: quita los dos permisos de lectura. Pídele a Claude: «borra de `~/.claude/settings.json`, en `permissions.allow`, solo estas dos líneas»:

   ```
   Read(~/thw/**)
   Read(~/.claude/plugins/cache/helix-spark/thw/**)
   ```

   Si usas otra carpeta de configuración (`CLAUDE_CONFIG_DIR`), la segunda línea empieza con `Read(//`.

Tus notas (`~/thw`) se quedan. `settings.json.antes-de-thw`, junto a tu configuración, es la copia de cómo estaba antes del último cambio de thw.

## Qué es y qué toca

Un skill es una instrucción guardada que Claude sigue igual cada vez. Casi todo es texto y nada pide contraseñas. Hay dos excepciones, a la vista: «prepara mis herramientas» instala apps y conecta tu gestor de tareas, y «respalda mi proyecto» sube a GitHub o publica en Vercel, siempre con tu «sí»; y un aviso corto (`hooks/aviso.sh`; en Windows sin Git, su copia `hooks/aviso.ps1`, que corre con PowerShell) que al abrir Claude le pasa tu perfil (`~/thw/memoria.md`), una regla fija (`hooks/reglas.md`) y revisa si tu revisión semanal tiene más de 7 días. El aviso solo lee archivos; no escribe ni manda nada. Al instalar, thw agrega a tu `~/.claude/settings.json` dos permisos de solo lectura (su carpeta `~/thw` y su propio plugin) para no preguntarte cada vez que lee tu memoria (valen en cualquier conversación de Claude); si el archivo ya existía, antes deja un respaldo en `settings.json.antes-de-thw` (`scripts/permisos.sh`).

La regla fija: si le pides lo mismo dos veces, o repites el mismo contexto, Claude te sugiere al final de su respuesta convertirlo en proyecto. Una vez por conversación, y si dices que no, no insiste.

## Los 29 skills

**Para el trabajo de todos los días**

| Escribe | Para qué |
|---|---|
| «bienvenida» | Empieza aquí: te conoce, arma tu perfil y hace contigo tu primera tarea. |
| «prepara mis herramientas» | Solo herramientas: carpeta `~/thw`, Obsidian, dictado y tu gestor de tareas (Linear, Plane o Todoist). Paso por paso. |
| «importa lo que tengo en Claude» | Ya usabas Claude: trae tu perfil, tus proyectos y lo que decidiste a tu carpeta. Solo agrega. |
| «revisa mis proyectos importados» | Después de importar: eliges qué proyectos activas, juntas, pausas o archivas, y haces hoy el primer paso de uno. |
| «arma mi contexto» | Que Claude te conozca: a qué te dedicas, tus proyectos, cómo llamas a las cosas. |
| «descarga esta idea» | Traes una idea sin forma: te hace hasta 3 preguntas y la deja como un encargo claro. |
| «hazme el prompt» | Necesitas un buen prompt, o tienes uno que no funciona. |
| «ayúdame a decidir» | Tienes una pregunta abierta: te da tres caminos, lo que cuesta cada uno y una recomendación. Espera tu «sí». |
| «aterriza esto» | Ya dijiste que sí: pasos con fecha y cómo se mide. |
| «buenos días» | Arrancas el día: tus 3 prioridades y lo que toca revisar. |
| «cierra el día» | Terminas de trabajar: qué quedó, qué falta y dónde retomar. |
| «siguiente misión» | Aprendes el método haciéndolo: 16 misiones de 10 minutos con tareas tuyas, de Responde a Actúa. «buenos días» te propone la de hoy. |

**Para tener orden**

| Escribe | Para qué |
|---|---|
| «nuevo proyecto» | Crea un área, proyecto, tarea, decisión o recurso con su plantilla, y revisa tus reglas antes. |
| «ordena mis archivos» | Tus archivos sueltos (Descargas, Escritorio) a su lugar: proyectos, áreas, biblioteca y archivo. Solo mueve con tu «sí», nunca borra y se puede deshacer. |
| «revisión semanal» | 15 minutos a la semana: revisa tus proyectos y notas contra tus reglas y arregla lo roto con tu «sí». |
| «busca en mis notas» | Encuentra lo que ya hiciste: en tus notas, tus conversaciones pasadas y tu gestor de tareas. |
| «qué puedo hacer» | Un recorrido por todo lo que hace thw, un grupo a la vez, con la frase de cada receta. |
| «manda mi reporte» | Le mandas a quien te compartió thw qué funcionó y qué falló, sin datos tuyos. Lo ves completo antes y tú lo envías. |
| «qué es The Helix Way» | Qué es The Helix Way, las 4 etapas, en qué nivel vas y cómo seguir. 5 minutos. |
| «respalda mi proyecto» | Respalda un proyecto en GitHub (privado) o publica una página en internet con Vercel, con tu «sí» antes de subir. |
| «modo enfoque» | Modo enfoque: respuestas armadas para actuar. De Ayoub Ghriss (MIT), en inglés. |

**Reglas del chef** (no hacen el trabajo: cuidan cómo se hace)

| Escribe | Para qué |
|---|---|
| sola (`thw:flow-entregables`) | Vas a hacer un plan, una propuesta o un documento: primero se acuerda la forma y luego se construye. |
| sola (`thw:flow-envios`) | Algo va a salir hacia otra persona (correo, WhatsApp): borrador completo, tu «sí» y después el envío. |
| sola (`thw:flow-ejecucion`) | A media tarea: si algo falla tres veces, crece de más o resulta falso, se detiene y te avisa. |
| «investiga a fondo» | Investigar para decidir: arranca por la decisión y entrega un resumen corto con fuentes. |
| «pásale un Fletcher» | Subir de nivel algo ya hecho: un tribunal de expertos lo califica y se corrige por partes. |

**Para presentar**

| Escribe | Para qué |
|---|---|
| «hazme una presentación» | Antes de cualquier presentación: la historia, cuánto texto y qué formato. |
| sola (`thw:html-presentations`) | Presentación para proyectar desde el navegador. |
| sola (`thw:pptx-presentations`) | Presentación en PowerPoint. |

No tienes que acordarte de los nombres. Puedes describir lo que necesitas y Claude elige el skill.

## El orden

`bienvenida` una vez → `descargar` → `decidir` → tu «sí» → `aterrizar` → `wrap-it-up`.

`buenos-dias` abre el día, `wrap-it-up` lo cierra y `revision-semanal` ordena la semana.

Tus proyectos viven en Linear, Plane o Todoist (apps de proyectos y tareas; eliges una) y tus notas en `~/thw`, que se ve como cuaderno con Obsidian (una app gratis para leer y editar notas). Sin gestor todo funciona igual, guardado en `~/thw`.

## Dónde se guarda lo tuyo

Lo tuyo queda en una carpeta de tu computadora, `~/thw/` (las auditorías de `fletcher` van junto al trabajo que revisan). Los archivos no se suben a ningún lado. Lo que sí viaja: lo que le escribes a Claude va a Claude, lo que pones en tu gestor va a tu gestor, y si dictas con Wispr Flow tu voz pasa por su servicio (Handy no). Antes de escribir, cada skill te enseña lo que va a guardar y espera tu «sí».

Tu carpeta nace con el orden de The Helix Way (el mapa completo queda en `~/thw/LEEME.md`):

| Lugar | Qué guarda |
|---|---|
| `memoria.md` | Lo que Claude sabe de ti al abrir cada conversación: quién eres, reglas, decisiones y pendientes. Máximo 30 líneas. |
| `ontologia.md` · `tablero.md` | Tus áreas → iniciativas con número → proyectos, y en qué va cada uno (o en tu gestor). |
| `areas/` · `proyectos/` | Una carpeta por área y por proyecto; cada proyecto con su bitácora, entregables, hoja de 30 días y ficha de caso. |
| `biblioteca/` | Lo que consultas o reusas: prompts, plantillas, marca y diseño, datos públicos, estudios, normativa y lecturas. Con un índice. |
| `bitacora/` | Lo que pasó y por qué: una entrada por día y una por revisión semanal. Solo crece. |
| `pedidos/` · `aprendizajes/` | Tus recetas guardadas y lo que cada skill aprende de tus correcciones. |
| `registro.md` | Tu nivel en el método, tu semáforo de datos y tus permisos. |
| `inbox/` · `archivo/` | Lo suelto por acomodar, y lo que ya no está vigente. Nada se borra. |
| `progreso.md` · `SEGUIMIENTO.md` · `reglas/` | Tu ruta en thw, lo que toca revisar si sirvió y tus números. |

¿Ya tenías la carpeta con los nombres de antes (`perfil.md`, `planes/`, `recursos/`, `learnings/`)? Escribe «prepara mis herramientas»: te propone moverla al orden nuevo, sin borrar nada.

## Extras (opcionales)

No vienen en thw: son de otros autores. Escribe «instala extras» y thw te explica cada uno y lo instala con tu «sí», igual en Claude Code y en Codex.

| Extra | Para qué |
|---|---|
| impeccable | Pulir y revisar diseño |
| frontend-design | Páginas y pantallas con mejor diseño |
| ui-ux-pro-max | Guías de diseño de interfaces |
| playwright | Que la IA use un navegador (abrir páginas, llenar formularios) |
| documentos | Leer y crear PDF, Word, Excel y PowerPoint |
| skill-creator | Hacer tus propios skills |
| claude-mem | Que la IA recuerde tus conversaciones pasadas (deja un proceso corriendo y guarda tus conversaciones en tu computadora) |
| firecrawl | Leer páginas web difíciles (pide cuenta y llave; después del cupo gratis, cobra) |
| superpowers | Para quien ya programa: planes, pruebas y revisión de código |
| agent-reach | Que la IA lea internet: buscar en la web, YouTube y GitHub (gratis; tus búsquedas pasan por servicios de terceros) |

Regla de datos: no pegues contraseñas, datos bancarios ni datos de tus clientes. Si la tarea los trae, ponlos entre corchetes: [CLIENTE], [MONTO], [CUENTA].


## Licencia

MIT. Puedes usarlo, copiarlo y cambiarlo; ver [LICENSE](LICENSE). El skill `i-have-adhd` trae su propia licencia MIT, de su autor.
