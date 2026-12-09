# helix-spark

Plugin de Claude Code con **The Helix Way para uso personal**: 24 skills para pedir bien, decidir, aterrizar, presentar, cerrar el día y revisar si lo que hiciste sirvió.

Un skill es una instrucción guardada que Claude sigue igual cada vez. Casi todo es texto y nada pide contraseñas. Hay dos excepciones, a la vista: «prepara mis herramientas» instala apps y conecta Linear, y «respalda mi proyecto» sube a GitHub o publica en Vercel, siempre con tu «sí»; y un aviso corto (`hooks/aviso.sh`) que al abrir Claude le pasa tu perfil (`~/thw/perfil.md`), una regla fija (`hooks/reglas.md`) y revisa si tu revisión semanal tiene más de 7 días. El aviso solo lee archivos; no escribe ni manda nada.

La regla fija: si le pides lo mismo dos veces, o repites el mismo contexto, Claude te sugiere al final de su respuesta convertirlo en proyecto. Una vez por conversación, y si dices que no, no insiste.

## Instalar

**La forma corta:** abre [CORRE-ESTO.md](CORRE-ESTO.md), copia el texto y pégalo en Claude Code. Claude instala el plugin y empieza tu bienvenida.

**Paso por paso:**

1. Abre Claude Code (la pestaña **Code** de la app de Claude, o `claude` en la terminal).
2. Escribe este comando y envíalo:

   ```
   /plugin marketplace add musalabalpha/helix-spark
   ```

3. Escribe este otro y envíalo:

   ```
   /plugin install thw@helix-spark
   ```

4. Abre una conversación nueva y escribe «bienvenida». Claude te pregunta qué quieres resolver, hace contigo una tarea real tuya, arma tu perfil y te deja tu siguiente paso para mañana. Tarda unos 15 minutos. Más adelante te ofrece un recorrido opcional de unos 30 minutos, que se puede partir en dos.

Si `/plugin` no responde en tu app, abre la Terminal y usa `claude plugin marketplace add musalabalpha/helix-spark` y luego `claude plugin install thw@helix-spark`.

**En Codex** (terminal o app): `codex plugin marketplace add musalabalpha/helix-spark` y luego `codex plugin add thw@helix-spark`. Al reabrir Codex, en «Hooks need review» elige «Trust all and continue» (así thw te reconoce al arrancar). Se usa igual que en Claude: escribe «bienvenida». O pega el texto de [CORRE-ESTO.md](CORRE-ESTO.md): es el mismo para Claude y Codex.

**Actualizar:** `/plugin marketplace update helix-spark`. **Quitar:** `/plugin uninstall thw@helix-spark`.

## Los 24 skills

**Para el trabajo de todos los días**

| Escribe | Para qué |
|---|---|
| «bienvenida» | Empieza aquí: te conoce, arma tu perfil y hace contigo tu primera tarea. |
| «prepara mis herramientas» | Solo herramientas: carpeta `~/thw`, Obsidian, dictado y Linear. Paso por paso. |
| «arma mi contexto» | Que Claude te conozca: a qué te dedicas, tus proyectos, cómo llamas a las cosas. |
| «descarga esta idea» | Traes una idea sin forma: te hace hasta 3 preguntas y la deja como un encargo claro. |
| «hazme el prompt» | Necesitas un buen prompt, o tienes uno que no funciona. |
| «ayúdame a decidir» | Tienes una pregunta abierta: te da tres caminos, lo que cuesta cada uno y una recomendación. Espera tu «sí». |
| «aterriza esto» | Ya dijiste que sí: pasos con fecha y cómo se mide. |
| «buenos días» | Arrancas el día: tus 3 prioridades y lo que toca revisar. |
| «cierra el día» | Terminas de trabajar: qué quedó, qué falta y dónde retomar. |

**Para tener orden**

| Escribe | Para qué |
|---|---|
| «nuevo proyecto» | Crea un área, proyecto, tarea, decisión o recurso con su plantilla, y revisa tus reglas antes. |
| «revisión semanal» | 15 minutos a la semana: revisa tus proyectos y notas contra tus reglas y arregla lo roto con tu «sí». |
| «busca en mis notas» | Encuentra lo que ya hiciste: en tus notas, tus conversaciones pasadas y Linear. |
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

Tus proyectos viven en Linear (una app de proyectos y tareas) y tus notas en `~/thw`, que se ve como cuaderno con Obsidian (una app gratis para leer y editar notas). Sin Linear todo funciona igual, guardado en `~/thw`.

## Dónde se guarda lo tuyo

Lo tuyo queda en una carpeta de tu computadora, `~/thw/` (las auditorías de `fletcher` van junto al trabajo que revisan). Los archivos no se suben a ningún lado. Lo que sí viaja: lo que le escribes a Claude va a Claude, lo que pones en Linear va a Linear, y si dictas con Wispr Flow tu voz pasa por su servicio (Handy no). Antes de escribir, cada skill te enseña lo que va a guardar y espera tu «sí».

| Archivo | Qué guarda |
|---|---|
| `perfil.md` | Quién eres, cómo trabajas y cómo quieres que te hable Claude. Lo lee en cada conversación. |
| `reglas/` | Tus reglas de Linear y de tus notas, con tus números. |
| `inbox/` | Ideas y cosas sueltas. Se vacía cada semana. |
| `recursos/` | Enlaces, archivos y contactos que reutilizas. |
| `revisiones/` | Una revisión por semana. |
| `archivo/` | Lo que ya no está vigente. Nada se borra. |
| `bitacora/` | Un cierre por día. |
| `prompts/` | Los prompts que repites. |
| `planes/` | Planes, proyectos y decisiones. |
| `instrucciones-claude.md` | Tus instrucciones para pegar en la app de chat de Claude. |
| `progreso.md` | Dónde vas aprendiendo y tus siguientes 3 pasos. |
| `SEGUIMIENTO.md` | Lo que hay que revisar después para ver si sirvió. `buenos-dias` te lo pregunta cuando vence. |
| `learnings/` | Lo que cada skill aprende de tus correcciones. |

## Extras (opcionales)

No vienen en este plugin: son de otros autores. Instálalos solo si los vas a usar. Cada uno es un comando en Claude Code (o `claude plugin …` en la Terminal).

| Extra | Para qué | Instalar |
|---|---|---|
| frontend-design | Páginas y pantallas con mejor diseño | `/plugin install frontend-design@claude-plugins-official` |
| impeccable | Pulir y revisar diseño | `/plugin marketplace add pbakaus/impeccable` y `/plugin install impeccable@impeccable` |
| ui-ux-pro-max | Guías de diseño de interfaces | `/plugin marketplace add nextlevelbuilder/ui-ux-pro-max-skill` y `/plugin install ui-ux-pro-max@ui-ux-pro-max-skill` |
| playwright | Que Claude use un navegador (abrir páginas, llenar formularios) | `/plugin install playwright@claude-plugins-official` |
| skill-creator | Hacer tus propios skills | `/plugin install skill-creator@claude-plugins-official` |
| Documentos | Leer y crear PDF, Word, Excel y PowerPoint | `/plugin marketplace add anthropics/skills` y `/plugin install document-skills@anthropic-agent-skills` |
| claude-mem | Que Claude recuerde tus conversaciones pasadas | `/plugin marketplace add thedotmack/claude-mem` y `/plugin install claude-mem@thedotmack` |
| firecrawl | Leer páginas web difíciles | `/plugin install firecrawl@claude-plugins-official` |

Antes de instalar:
- **firecrawl** pide una cuenta y una llave de Firecrawl; después del cupo gratis, cobra.
- **claude-mem** deja un proceso corriendo y guarda tus conversaciones en una base de datos en tu computadora.
- Si `claude-plugins-official` no aparece, agrégalo una vez: `/plugin marketplace add anthropics/claude-plugins-official`.

**Para después:** `superpowers` (`/plugin install superpowers@claude-plugins-official`). Es para cuando ya programas con Claude: planes, pruebas y revisión de código.

Regla de datos: no pegues contraseñas, datos bancarios ni datos de tus clientes. Si la tarea los trae, ponlos entre corchetes: [CLIENTE], [MONTO], [CUENTA].

