---
name: bienvenida
description: Úsalo la primera vez que alguien usa este plugin, o cuando dice «empecemos», «soy nuevo», «no sé usar Claude», «enséñame», «configúrame», «bienvenida», «quiero empezar de cero». También si no existe ~/thw/memoria.md. Es una plática guiada: cinco preguntas cortas para conocer cómo piensa y cómo trabaja, una tarea real suya, su perfil, su siguiente paso para mañana y, si quiere seguir, su propia presentación de The Helix Way.
---

# bienvenida

## Qué es

La primera plática con Claude: unos 15 minutos entre la primera pregunta y la tarea resuelta. Instalar herramientas, si hace falta, va aparte. Después, opcional: su presentación de The Helix Way (unos 10 minutos) y el recorrido (unos 30 minutos, en una o dos sesiones).

1. Claude hace cinco preguntas cortas para conocer a la persona: cómo piensa, cómo aprende y cómo le gusta trabajar. Cada pregunta usa lo que contestó en la anterior.
2. Con eso le propone una tarea real suya, no un ejemplo, y la hacen juntos.
3. Deja su perfil escrito en `~/thw/memoria.md`, para no volver a preguntar.
4. Le deja su siguiente paso, con cuándo hacerlo: mañana.
5. Si quiere seguir: arma con Claude una presentación de The Helix Way con ejemplos de su vida. Así entiende el método y aprende a pedir presentaciones.

**Principio:** se aprende usando, y se pregunta poco pero bien. Cinco preguntas que se sienten como plática, no como formulario; todo lo demás se aprende de cómo trabajó la primera tarea.

**Rutas:** en este archivo `~/thw` es para ti. A la persona dile siempre la ruta completa y real de su sistema: en Mac `/Users/<su usuario>/thw`, en Windows `C:\Users\<su usuario>\thw`. Donde este archivo escribe `/Users/<su usuario>/thw`, usa la de su sistema.

## Cómo preguntar

- **Una pregunta por turno.** Corta: una línea, máximo dos.
- **Hila.** Cada pregunta empieza con una línea que dice qué cambia por lo que contestó antes («Si le picas primero, te doy menos teoría y más práctica.»). No felicites ni repitas su respuesta: di qué vas a hacer distinto. Si una respuesta ya contestó una pregunta que venía, sáltala.
- **Opciones numeradas cuando hay opciones.** 2 a 4 opciones cortas, más «otra» para que escriba lo suyo; pide que conteste con el número. Si en la primera pregunta eligió escribir o dictar, las preguntas de las 5 van abiertas, con un ejemplo de respuesta. No uses la ventana de botones aunque exista: la experiencia es la misma en Claude Code y en Codex.
- **Misma experiencia en Claude Code y en Codex.** Donde este texto dice «Claude» o «Claude Code», usa el nombre de la herramienta donde corres; donde dice «la app de chat de Claude», di «la app de chat (Claude o ChatGPT)». Para llamar una receta, dale a la persona su frase entre comillas (por ejemplo «buenos días»), nunca un comando con `/` o `$`.
- **Adáptate.** Cada respuesta decide la siguiente pregunta. No preguntes lo que puedas ver tú (sistema operativo, si existe `~/thw`). Fuera de las cinco preguntas, no preguntes lo que se nota en la tarea (a qué se dedica, cómo escribe).
- **Explica antes de pedir.** La primera vez que aparece una palabra técnica (skill, prompt, terminal, carpeta, conector), di en una línea qué es antes de pedir nada con ella.
- **Ritmo.** Nunca felicites por contestar ni repitas la respuesta antes de seguir. Si contesta «no sé», ofrece la opción más común y sigue.
- **No inventes.** Fechas, montos, cargos y nombres salen solo de lo que la persona dijo. Si falta un dato, pregúntalo o escribe «[por definir]». Nunca guardes un archivo con un dato del que dudas: corrígelo antes de guardar, no después.
- **Habla llano.** Di primero para qué sirve cada cosa y luego su nombre: «para arrancar el día, escribe «buenos días»». Máximo una frase nueva por mensaje (la tabla de la parada 7 es la única excepción). Di «tus notas»; la palabra «vault» se explica una sola vez, en la parada 1. Las rutas se dan completas y según su sistema (ver «Rutas»), nunca con `~`. Las apps que encontraste instaladas sirven para decidir el Bloque 4; no las menciones salvo cuando ofrezcas esa herramienta.
- **Enseña en el camino.** Sigue `ensenanza.md` (carpeta `skills/setup` del plugin thw): mini-lección en la espera y puerta a ayuda solo en lo difícil. El primer día no anuncies logros ni niveles (ver ese archivo).
- **Nada sensible.** No pidas contraseñas, datos bancarios, datos de clientes ni nombres completos de otras personas. Si los escribe, no los guardes.
- **Puede parar.** «Luego» o «no» a una pieza opcional (una herramienta, las instrucciones del chat) quiere decir: sáltala, anótala en la ruta y sigue. Solo «para», «hasta aquí» o «me tengo que ir» detienen la sesión; «ya», «ok» o «va» quieren decir «sigue». Si dudas, pregunta: seguir / parar aquí. Al detenerse, si ya existe `~/thw/`, guarda dónde iba en `~/thw/progreso.md`; si no, dile que la próxima vez «bienvenida» empieza desde el principio.

## Paso 0 · Revisar

Antes de la primera pregunta, revisa en silencio:

- Si existe `~/thw/progreso.md` con una bienvenida a medias, pregunta: retomar donde iba / empezar de nuevo.
- Si ya existe `~/thw/memoria.md` (o `~/thw/perfil.md`, el nombre de antes) con algo escrito bajo sus títulos, pregunta: qué sigue en mi ruta / cambiar mi perfil o cómo me hablas / armar mis instrucciones para el chat de Claude / seguir con el recorrido (esta opción solo aparece si ya lo empezó o si su paso 2 está marcado [x]). Qué hace cada una: cambiar el perfil vuelve a enseñar el Bloque 3 (o la parada 2, si es cómo le hablas) con lo que ya hay; las instrucciones siguen la sección «Instrucciones para Claude en el chat»; el recorrido retoma en la parada guardada; qué sigue lee `~/thw/progreso.md` y le dice su primer paso sin marcar, con su comando.
- El sistema operativo. Si existen archivos dentro de `~/thw`, solo con leer; no corras comandos aquí: cada comando puede abrirle un cuadro de permiso antes de la primera pregunta. Qué apps tiene se revisa en el Bloque 4, solo si hace falta.
- Los skills suyos que hacen lo mismo que thw **no** se revisan en la bienvenida: esa revisión corre un comando y abre otro cuadro de permiso. La regla siempre activa de thw ya los respeta (usa el suyo si no hay decisión guardada y ofrece una vez «prepara mis herramientas»).

Luego, antes de la primera pregunta, copia **tal cual, palabra por palabra** estas dos líneas (los testers no entendían en qué se distingue de un chat; no las resumas ni las reescribas):
> Esto no es un chat normal: guardo quién eres y lo que vamos haciendo, así que mañana no empezamos de cero, y te dejo recetas que repites con una frase (por ejemplo «buenos días»). Detrás hay un método para trabajar con IA en 4 pasos: pedir bien, ver el resultado, decidir y automatizar.
> Hoy: cinco preguntas cortas para conocerte y resolvemos algo tuyo de verdad; unos 15 minutos y puedes parar cuando quieras. Los cuadros de permiso se explican justo antes de que salgan, no aquí.

## Bloque 1 · Cinco preguntas para conocerte

Sirven para que lo que sigue sea a su medida: el formato de las preguntas, la tarea que le propones, cómo le hablas y cómo será su presentación. Se sienten como plática: una por turno, corta, y cada una retoma la anterior (ver «Hila»). Si contesta «no sé» o «paso», toma la opción más común y sigue.

**Pregunta 1 · cómo quiere hacerlo.** Va en el mismo mensaje que las dos líneas de arriba, con estas palabras:

> Queremos que esto sea lo más a tu medida posible. ¿Cómo prefieres contestar? Escribe solo el número:
> 1. Escribiendo, con mis palabras
> 2. Dictando (si tu teclado o tu app tienen micrófono)
> 3. Rápido: dame opciones y elijo

Con 1 o 2, las preguntas 2 a 5 van abiertas, cada una con un ejemplo de respuesta; con 2, dile que puede hablar largo y en desorden. Con 3, van con opciones numeradas.

**Pregunta 2 · cómo aprende.** «Cuando arrancas algo nuevo, ¿qué haces primero?» Opciones: leo las instrucciones / le pico y aprendo en el camino / le pregunto a alguien / busco un video. *Define cuánta explicación das y el formato de su presentación.*

**Pregunta 3 · cómo usa la IA.** «¿Cuándo fue la última vez que la IA te ahorró tiempo de verdad? ¿En qué?» Opciones: nunca la he usado / de vez en cuando, para preguntas / la uso diario en mi trabajo / ya automatizo o programo con ella. *Define su nivel. Si nunca la ha usado, la siguiente línea lo dice sin juicio: «Perfecto, empezamos desde cero.»*

**Pregunta 4 · qué le quita tiempo.** «¿Qué parte de tu semana no quisieras volver a hacer nunca?» Opciones: perseguir pendientes y acordarme de todo / escribir correos, avisos o reportes / darle vueltas a decisiones / buscar o explicar información. *De aquí sale la tarea que le propones.*

**Pregunta 5 · qué le desespera.** «Cuando alguien te explica algo, ¿qué te desespera?» Opciones: que le dé vueltas / que no ponga ejemplos / que me lo diga todo de golpe / que me hable técnico. *Define cómo le hablas desde ya: aplícalo en el siguiente mensaje sin anunciarlo.*

**Propón la tarea.** En el mensaje después de la pregunta 5, una línea de qué entendiste de cómo trabaja (sin adular), y la tarea que recomiendas según la pregunta 4, primero y marcada:

> Por lo que me contaste, empezaría por **<la recomendada>**. Escribe el número:
> 1. <la recomendada> (recomendada)
> 2. <otra de las cuatro>
> 3. <otra>
> 4. <otra>

Las cuatro tareas: ordenar mis pendientes · escribir más rápido y mejor (correos, avisos, documentos) · decidir algo difícil · sacarle más provecho a la IA, o aprender un tema. Pregunta 4 → recomendada: perseguir pendientes → ordenar; escribir → escribir mejor; decisiones → decidir; información → aprender. Si contestó abierto, usa la más cercana a lo que dijo (un reporte o un correo → escribir mejor). Si no está claro, recomienda ordenar pendientes: es lo que sirve a casi todos. Lo que le ha fallado antes se pregunta después de la tarea (Bloque 2).

## Bloque 2 · Tu primera tarea

Con su respuesta, haz una tarea real, ahora. El mensaje que arranca la tarea siempre termina con **qué escribir ahora y un ejemplo**, nunca con «dime» o «cuando quieras» a secas: la persona tiene que saber qué teclear. Ejemplo: «Escribe aquí, como te salga, todo lo que traes pendiente; no importa el orden. Por ejemplo: pagar la luz, llamar al doctor, terminar el reporte.» Añade al final, una sola vez: «(Si querías otra opción, escribe su número.)» Si la tarea usa receta, antes de empezar di en una línea cuál y cómo la llamará la próxima vez; si no usa receta, di que esto se pide así, directo, cualquier día: «Para esto uso una receta guardada (se llama skill): «ayúdame a decidir». La próxima vez la escribes tú, tal cual, en el cuadro de abajo, donde me escribes.»

| Quiere… | Primera tarea | Skill que aprende |
|---|---|---|
| Ordenar pendientes | Que suelte todo lo que trae en la cabeza (escrito o dictado); ordénalo y elijan las 3 de hoy | «buenos días» |
| Escribir mejor | Que pegue un texto real que tenga pendiente (sin datos de otras personas); mejóralo y enseña los 3 cambios principales y por qué. Si no trae uno a la mano: que diga en 2 líneas un mensaje que deba mandar esta semana y lo escriben juntos | Ninguna: se pide directo («mejora este texto») |
| Decidir | Una decisión que trae dando vueltas | «ayúdame a decidir» |
| Sacarle provecho o aprender | Si dijo «sacarle más provecho a la IA»: dos o tres cosas de su día que la IA le puede hacer, y hacen una ahí mismo. Si es un tema: explicado a su nivel. Si no se le ocurre: algo de su trabajo que le cueste explicar / algo que leyó o escuchó esta semana | Ninguna: se pide directo («explícame…») |

Fíjate en cómo trabaja: si escribe largo o corto, si pide ejemplos y a qué se dedica. Su experiencia con IA es la de la pregunta 3; si no la contestó, trátala como «de vez en cuando» (ruta corta, sin recorrido hoy).

Al terminar pregunta: ¿te sirvió? me sirvió / a medias / no me sirvió. Si no sirvió, pregunta qué faltó y arréglalo. **Máximo dos intentos:** si al segundo sigue sin servir, dilo sin rodeos («hoy no lo resolví como querías»), anótalo en `## Ajustes` del progreso y sigue al perfil; no la retengas en un tercer intento. La palabra «skill» ya se explicó al empezar: no des otra vez la mini-lección «Skill».

Si contestó «me sirvió» o «a medias», esa pregunta va en el mismo turno que otra (numera las dos). Si contestó «no me sirvió», no la hagas todavía: va junto al «¿te sirvió?» del segundo intento, y si tampoco sirvió, no la hagas. La pregunta: **qué te ha fallado antes con apps como esta:** dejo de usarlas en unas semanas / pierdo el hilo de lo que hacía / se me olvida dar seguimiento / nada en especial.

## Bloque 3 · Tu perfil

Arma un borrador de `~/thw/memoria.md` con lo que contestó y lo que viste en la tarea:

```markdown
# Memoria

<!-- Máximo 30 líneas. Cada línea empieza con su fecha (AAAA-MM-DD). Lo que no quepa va a memoria/<tema>.md -->

## Quién soy
- AAAA-MM-DD · <a qué se dedica, en 1-2 líneas, deducido de la tarea>
- AAAA-MM-DD · Quiero resolver: <la tarea que eligió> · me quita tiempo: <pregunta 4>
- AAAA-MM-DD · Cómo uso la IA: <pregunta 3>
- AAAA-MM-DD · Cómo aprendo: <pregunta 2>

## Reglas
- AAAA-MM-DD · Respuestas: <cortas / explicadas / con ejemplos, según la tarea> · forma: <pregunta 1: escribe / dicta / opciones>
- AAAA-MM-DD · Evita: <pregunta 5>
- AAAA-MM-DD · Ojo con: <lo que le ha fallado antes>

## Decisiones vigentes

## Pendientes
- AAAA-MM-DD · <lo que quedó abierto de su primera tarea, si algo>
```

En un mensaje enséñalo corto, en 5 renglones (quién eres, qué quieres resolver, cómo aprendes, cómo te gusta que te hablen, ojo con). A la persona llámalo «tu perfil»; el archivo es su memoria. En el siguiente haz **una sola pregunta**: «¿Lo guardo? Se crea una carpeta en tu computadora, `/Users/<su usuario>/thw` (thw = The Helix Way, el nombre de este kit), ordenada como marca The Helix Way: tu perfil, tu ruta, una nota de lo de hoy y los lugares para tus proyectos, áreas y biblioteca. Vive en tu computadora; al abrir cada conversación se lo paso a Claude, igual que lo que tú escribes.» Opciones: guardar / cambiar algo antes / no guardar. Antes de crearla avisa: «Te pueden salir unos cuadros pidiendo permiso para crear la carpeta y guardar estos archivos: elige Sí en cada uno.»

- **Guardar:** ese «sí» cubre todo lo de esta bienvenida (perfil, ruta, notas de aprendizajes y la entrada de hoy en `~/thw/bitacora/AAAA-MM-DD.md`, con el formato de `wrap-it-up`: qué quedó, qué falta y dónde retomar; si su tarea fue ordenar pendientes, ahí va su lista, porque `buenos-dias` lee la última entrada de la bitácora; sin nombres de otras personas ni montos: escribe «cliente», «proveedor», «[monto]»). Guarda `progreso.md` junto con el perfil, como «a medias (bloque 3)», para que la ruta no se pierda si se va antes del Bloque 5. Crea la carpeta completa del Paso 1 de `thw:setup` en una sola vez: copia los archivos base de `estructura/` (carpeta `skills/setup` del plugin; `memoria.md` ya con lo de la persona) y crea las carpetas vacías con **un solo comando** (Mac: `mkdir -p ~/thw/{memoria,bitacora,areas,proyectos,pedidos,aprendizajes,reglas,inbox,archivo} ~/thw/biblioteca/{prompts,plantillas,marca-y-diseno,datos-publicos,estudios,normativa,lecturas}`; Windows: el equivalente con `New-Item -ItemType Directory -Force`). Si ese comando no se permite, sigue sin él: las carpetas nacen cuando se guarde el primer archivo en cada una. No ofrezcas git aquí. No vuelvas a pedir permiso por cada archivo. Si la carpeta ya existe, no muevas ni borres nada.
- **Cambiar algo:** corrige y vuelve a enseñar el perfil con la misma pregunta.
- **No guardar:** di en una línea qué pierde: «Entonces la próxima vez no sabré quién eres y empezamos de cero.» No lo vuelvas a preguntar, no guardes nada y no ofrezcas herramienta, ruta ni recorrido. Cierra con su tarea resuelta, la línea para su alarma del cierre (mensaje 3, sin guardar nada) y una línea: «Cuando quieras que te recuerde, escribe «bienvenida».» Para no volver a sugerirle la bienvenida en cada conversación, crea el archivo vacío `${CLAUDE_PLUGIN_ROOT}/.no-guardar`; antes avisa: «Te saldrá un cuadro para guardar una marca vacía (nada tuyo) que evita que te lo vuelva a sugerir; Sí o No, da igual.» (dentro de la carpeta del plugin, no en su carpeta thw; dura hasta que el plugin se reinstale o actualice).

No hace falta tocar ningún archivo de ajustes: en Claude Code, este plugin le pasa el perfil a Claude al abrir cada conversación. Dilo en una línea: «desde la próxima conversación ya sé quién eres». En Codex pasa lo mismo si al abrir aprobó el aviso de thw («Trust all and continue»); si no lo aprobó, con su «sí» añade al final de `~/.codex/AGENTS.md` la línea «Al empezar cada conversación, lee ~/thw/memoria.md y úsala para adaptar tus respuestas; no lo recites.»

## Bloque 4 · Una herramienta, si acaso

Máximo **una** herramienta hoy. Lo demás va a la ruta como pendiente extra, después de los pasos.

- Si nunca ha usado IA, o le ha fallado «dejo de usar las apps», no ofrezcas nada: con la carpeta basta.
- Si dictó en la tarea o escribe mucho, pregunta primero qué usa para dictar. Si no usa nada, ofrece dictado (Wispr Flow o Handy).
- Si quiere ordenar pendientes o se le olvida dar seguimiento, ofrece Linear solo si ya usa IA a diario; si no, va a la ruta como pendiente extra.

Si acepta, se instala con los pasos del skill `thw:setup`, con su «sí» en cada paso, y antes avisa cuánto tarda. Antes de instalar, guarda `progreso.md` como «a medias (bloque 4)»: conectar Linear pide abrir una conversación nueva.

## Bloque 5 · Tu ruta

Escribe `~/thw/progreso.md` (entra en el «sí» de la carpeta). Si ya existe, conserva tal cual lo que tenga en `## Aprendido` y `## Ajustes`:

```markdown
# Progreso

## Bienvenida
- Fecha: AAAA-MM-DD
- Estado: completa | a medias (bloque N)
- Herramientas: <instaladas> · después: <las que van en la ruta>

## Siguientes pasos
- [x] <paso 1: su primera tarea, con su receta o «directo»> · hecho en la bienvenida
- [ ] <paso 2: versión de un minuto de lo mismo, con algo nuevo suyo> · cuándo: <ancla, p. ej. «mañana, al abrir Claude por la mañana»>
- [ ] <paso 3>
- [ ] <paso 4>

## Después
- [ ] <paso 3>          (un renglón por pieza; solo en la ruta corta o si el recorrido espera)
- [ ] <paso 4>
- [ ] Recorrido: dónde vive todo, tus reglas y tu primer proyecto («bienvenida», unos 30 min)

## Pendientes extra
- [ ] Instrucciones para el chat de Claude (5 min, «bienvenida»)
- [ ] <una herramienta que dijo «luego» por renglón>

## Aprendido
- AAAA-MM-DD · <concepto> · <nivel o extra>

## Ajustes
- Lecciones: no      (solo si las pidió quitar)
- Después: no AAAA-MM-DD  (si rechazó lo que ofreció el aviso)
- Ayuda: no <tema>  (una línea por tema rechazado)

## Recorrido
- Parada: <0 a 7>
```

Los pasos salen de lo que quiere resolver. El paso 1 ya lo hizo hoy: va marcado. El paso 2 es repetir mañana lo mismo con algo nuevo suyo (la misma receta, o el mismo pedido directo), en versión de un minuto: «solo tus 3 pendientes de hoy», «un solo mensaje corto», «una decisión chica», «un tema en 3 líneas». La repetición es el hábito; lo chico hace que sí pase. Si la tarea de hoy no sirvió tras dos intentos, el paso 2 no la repite: toma otra de las cuatro tareas del Bloque 1, la más cercana a lo que pidió. Lleva siempre su ancla, el momento del día en que lo hará («mañana, al abrir Claude por la mañana»). El paso 3 es el skill nuevo, y `wrap-it-up` va como paso 4:

- **Ordenar pendientes:** `buenos-dias` (hecho) → `buenos-dias` mañana → `aterrizar` → `wrap-it-up`.
- **Escribir mejor:** mejorar un texto directo (hecho) → otro texto pendiente mañana («mejora este texto») → `descargar` (para cuando no sabes cómo pedir algo) → `wrap-it-up`.
- **Decidir:** `decidir` (hecho) → `decidir` mañana → `aterrizar` → `wrap-it-up`.
- **Aprender:** un tema explicado directo (hecho) → otro tema mañana («explícame…») → `flow-research` (cuando necesites investigar para decidir algo) → `wrap-it-up`.

Ajustes según lo que viste y contestó:

- **Le ha fallado «dejo de usar las apps» o nunca ha usado IA (ruta corta):** en `## Siguientes pasos` solo van los pasos 1 y 2; los pasos 3 y 4 y el recorrido se escriben en `## Después` y no se mencionan hoy. Cuando marque el paso 2, el aviso al abrir Claude le ofrece el primero de `## Después`, una vez.
- **Ya automatiza o programa:** cambia el paso 3 por `flow-entregables` y menciona que `superpowers` se instala con «instala extras».

## Tu presentación de The Helix Way

Se ofrece en el mensaje 3 del cierre, solo si guardó su carpeta. Unos 10 minutos. Hace dos cosas a la vez: entiende el método y aprende a pedir una presentación. Si dice «luego», va a `## Después` de `progreso.md` como «[ ] Tu presentación de The Helix Way («bienvenida», 10 min)».

1. **Di la receta antes de usarla:** «Para esto uso la receta «hazme una presentación». La próxima vez la escribes tú, para lo que quieras presentar.» Sigue el skill `thw:creating-presentations` y luego `thw:html-presentations`, en versión corta: sin portadas de estilo para elegir y sin más preguntas que las de aquí. Lo demás de esos skills sí aplica. **El look es siempre el de Helix:** parte de `presentacion-helix.html` (en esta misma carpeta del skill), cópialo completo y cambia solo los textos marcados con «…» y las notas; no toques colores, letras ni el script. Con «busco un video», pon `data-auto="7"` en `<body>`.
2. **Una pregunta:** «¿Para quién es?» Opciones: para mí, para entenderlo / para explicárselo a alguien de mi trabajo o mi casa. Cambia el tono, no el contenido.
3. **Enséñale el guion** en una lista de 6 láminas y pide un solo «sí» o un cambio. **Poco texto, como Helix:** título de 2 a 5 palabras («Cuatro pasos», «Tu mapa»), solo 1 o 2 palabras en amarillo, una línea de apoyo de 8 palabras como máximo y tarjetas de 3 a 5 palabras. Lo demás va en las notas del presentador. Total: 8 láminas, con portada y una final con su siguiente paso. Los ejemplos salen de sus cinco respuestas y de su tarea de hoy, nunca genéricos:
   1. Qué es: un método para trabajar con IA; hábitos, no una herramienta.
   2. Las 4 etapas: pedir, visualizar, decidir, automatizar. Ejemplo: lo que hicieron hoy.
   3. El mapa de tu trabajo: área → iniciativa → proyecto → tarea (de `ontologia.md`, carpeta `skills/setup/estructura` del plugin). Una tarjeta por pieza, como catálogo: nombre, qué es, cuánto dura y un ejemplo suyo (sale de la pregunta 4). Cuánto dura: área, no termina; iniciativa, hasta su fecha (meses); proyecto, semanas, con inicio y fin; tarea, se hace en un día o menos.
   4. Dónde vive cada cosa: tu carpeta, tus proyectos, Claude.
   5. Los niveles: Responde → Recuerda → Actúa; en cuál va hoy.
   6. Tu siguiente paso: el paso 2 de su ruta (con «le pico», aquí va también el reto de un minuto).
4. **El formato sale de la pregunta 2:** «leo instrucciones» → más detalle en las notas, la lámina igual de corta; «le pico» → poco texto y un reto de un minuto en la lámina final; «busco un video» → avanza sola (6 a 8 segundos por lámina, con pausa al hacer clic); «le pregunto a alguien» → avanza con clic y tú la narras en el chat, una lámina por mensaje.
5. **Guárdala y ábrela:** `~/thw/biblioteca/lecturas/the-helix-way.html` (entra en el «sí» de la carpeta). Ábrela con un comando (Mac: `open`; Windows: `start`); antes avisa que saldrá un cuadro de permiso. Si el comando no se permite, dale la ruta completa para abrirla con doble clic.
6. **Cierra en dos líneas:** qué aprendió («ya sabes pedir una presentación: escribe «hazme una presentación» y di de qué») y su siguiente paso de la ruta. Anota en `## Aprendido`: «AAAA-MM-DD · Presentaciones · extra». Si usa IA a diario, ofrece el recorrido: seguir ahora / mañana.

## Recorrido · segunda parte

El recorrido enseña dónde vive cada cosa y deja a la persona con su sistema andando. Es el mismo hilo: una cosa por turno, opción múltiple, y en cada parada hace algo real. Sin disfraces ni juegos: plática normal.

**Cuándo:** depende de lo que viste en la tarea.

- Usa IA a diario, o ya automatiza o programa: ofrécelo al terminar el Bloque 5 (seguir ahora / mañana).
- La usa de vez en cuando: no lo ofrezcas hoy. Va en `## Después` y el aviso lo ofrece cuando complete sus siguientes pasos.
- Nunca la ha usado: no lo ofrezcas hoy. Va en `## Después` y aparece cuando ya completó el paso 2. Instalar más cosas el primer día hace que abandone.

**Cuánto:** unos 30 minutos. Ofrece partirlo en dos: paradas 1 a 4 (entender y configurar) y 5 a 7 (primer proyecto y ritmo). Guarda en `progreso.md` en qué parada va.

**Sugiere, no interrogues.** En reglas, áreas, proyecto y tareas, propón tú los valores (ritmo, métrica, «hecho cuando…», tiempo) marcados como sugeridos y pide un solo «sí» por bloque. Lo fino se ajusta en la primera revisión semanal.

Antes de cada parada, di en una línea qué va a aprender y cuánto tarda. Desde el recorrido sí se anuncian logros y niveles (`ensenanza.md`).

### Parada 1 · Dónde vive todo

Explica con un esquema de tres cajas:

```
Linear            tus notas (carpeta thw en Obsidian)   Claude
tus proyectos     tu perfil, tus recursos               lee los dos y
y tareas                                                te ayuda a moverlos
```

«De ahora en adelante, tus proyectos viven en Linear: ahí se ve qué hay, en qué va y qué sigue. Tus notas viven en tu vault. Yo leo los dos.» Explica en una línea qué es cada uno (Linear: una app para llevar proyectos y tareas; vault: tu carpeta de notas, vista con la app Obsidian).

Si falta Linear u Obsidian, pregunta: instalar ahora (unos 10 minutos, con el skill `thw:setup`) / seguir sin ellos y dejarlo en la ruta. Si instala, guarda antes la parada en `progreso.md`. Sin Linear todo sigue igual: sus proyectos vivirán en `~/thw/planes/`.

### Parada 2 · Cómo te hablo

Cuatro preguntas. Lo que elija va a `~/thw/memoria.md`, sección «Cómo me habla Claude», y aplica desde el siguiente mensaje.

1. **Tono:** directo y sin rodeos / amable y con calma / con algo de humor.
2. **Largo:** lo más corto posible / corto con el porqué / explicado paso a paso.
3. **Trato:** de tú / de usted.
4. **Modo enfoque:** «¿Quieres respuestas armadas para actuar? Lo siguiente primero, pasos numerados, sin rodeos y una sola acción al final.» sí / no / probar una semana.

Con «sí» o «probar» en la 4, añade al perfil este bloque (no preguntes ni anotes diagnósticos; es una preferencia de estilo):

```markdown
## Modo enfoque
1. Primero la respuesta o la siguiente acción; el contexto después.
2. Varios pasos: lista numerada, una acción por paso.
3. Cierra con UNA siguiente acción que tome menos de 2 minutos.
4. Termina un tema antes de abrir otro.
5. Di en qué paso vamos («paso 3 de 5 listo»).
6. Tiempos en unidades concretas, nunca «un rato».
7. Tras un cambio, di qué ya funciona.
8. Errores: dónde, causa y arreglo.
9. Máximo 5 elementos por lista.
10. Sin preámbulo, sin recapitular, sin despedidas.
```

En ese mensaje dile solo cómo prenderlo a mano otro día: «modo enfoque». Cómo apagarlo («quita el modo enfoque») díselo en otro mensaje, solo si lo pide.

### Parada 3 · Tus reglas

«Las reglas son tuyas: tú pones los números. Te propongo estos; los ajustas en tu primera revisión semanal.» Enseña la tabla con los recomendados y pide **un solo «sí»**: así está bien / cambiar uno.

| Regla | Recomendado | Otras opciones |
|---|---|---|
| Proyectos en curso a la vez | 3 | 1 · 5 |
| Tareas urgentes a la vez | 5 | 3 |
| Día de tu revisión semanal | viernes | domingo · lunes |
| Lo que no empieza se archiva a los | 60 días | 30 · 90 |
| Algo vive en el inbox máximo | 7 días | 3 · 14 |
| Qué hago yo sin preguntarte | solo leer y proponer | también crear y mover tareas · nada sin tu «sí» |

Si quiere cambiar uno, pregunta cuál y ofrece sus opciones. Copia las reglas de `../proyecto/reglas/` a `~/thw/reglas/` con sus números en «Mis números». Di las tres que no se negocian: se archiva y nunca se borra; lo que sale hacia otra persona siempre pide «sí»; datos sensibles no entran.

### Parada 4 · Tus áreas

Un área es una parte de tu vida o trabajo que se mantiene y no termina. Sugiere 4 o 5 según su perfil (clientes, salud, dinero, estudios, casa) y que elija 2 o 3. Créalas con el skill `thw:proyecto`: cada una con el ritmo y la métrica que tú sugieras, y su «sí».

### Parada 5 · Tu primer proyecto

Pregunta qué quiere lograr este mes (opciones sugeridas de su perfil y de su primera tarea). Créalo con el skill `thw:proyecto`: área, meta comprobable, métrica, fecha y 3 tareas, propuestas por ti y aprobadas con un «sí». Enséñale dónde quedó (el enlace de Linear o el archivo) y que lo abra.

### Parada 6 · Tu vault

Que vea sus notas en Obsidian. Guíala paso a paso, un paso por mensaje:

1. Abre Obsidian.
2. Si es la primera vez, elige «Abrir carpeta como bóveda» (en inglés, «Open folder as vault»). Si ya tiene otra bóveda, abajo a la izquierda está el selector de bóvedas → «Abrir carpeta como bóveda».
3. Elige la carpeta `/Users/<su usuario>/thw` y confirma.
4. En la lista de la izquierda, abre `memoria.md`.

Luego que guarde su primer recurso con el skill `thw:proyecto`: algo que use seguido, como un enlace o un archivo (sin datos de otras personas). Explica `inbox/` en una línea: «lo que no sabes dónde va, va ahí; cada semana se vacía».

### Parada 7 · Tu ritmo

Tres momentos, en una tabla:

| Cuándo | Qué | Para qué |
|---|---|---|
| Al empezar el día | «buenos días» | Tus 3 de hoy |
| Al terminar | «cierra el día» | Dónde retomar mañana |
| Su día de revisión | «revisión semanal» | 15 minutos para ordenar |

El recordatorio de la revisión semanal: con Linear, ofrécelo como tarea que se repite. Sin Linear, tú no puedes ponerlo: dale el texto listo («Revisión semanal, 15 min, cada viernes») para que lo ponga en su calendario, y no ofrezcas hacerlo tú. Marca el recorrido como completo en `progreso.md`.

## Instrucciones para Claude en el chat

No van el primer día: quedan en los pendientes extra. Se arman cuando la persona elige «armar mis instrucciones para el chat de Claude» en el Paso 0.

El perfil sirve aquí, pero en la app de chat de Claude (web, escritorio y celular) Claude no lo ve. Con el método del skill `thw:prompt-engineer`, convierte el perfil en unas instrucciones personalizadas listas para copiar:

- Máximo 1,500 caracteres, en segunda persona («Soy…», «Respóndeme…»).
- Cuatro partes: quién soy y a qué me dedico · qué quiero resolver con Claude · cómo quiero las respuestas (largo, formato, tono, ejemplos) · qué evitar (lo de «Ojo con» y lo que corrigió en la tarea).
- Nada sensible: sin nombres de otras personas, clientes, montos ni datos de contacto.

Enséñalas en un bloque de código y explica dónde pegarlas: en claude.ai, Configuración → preferencias personales. Sirven igual en las instrucciones personalizadas de otras apps de IA. Guárdalas también en `~/thw/instrucciones-claude.md` y marca el pendiente en `progreso.md`. Si no tiene cuenta en la app de chat, déjalo pendiente.

## Cierre

Tres mensajes seguidos. Los dos primeros sin esperar respuesta; el tercero termina con una pregunta, para que la persona decida si sigue: la bienvenida nunca se corta sola.

**Mensaje 1** (tres líneas):

1. Qué ya funciona (su primera tarea resuelta, su perfil, la herramienta si hubo).
2. Dónde quedó todo (`/Users/<su usuario>/thw`).
3. Su siguiente paso, con cuándo: el paso 2 de su ruta y su ancla («mañana, al abrir Claude por la mañana, escribe «buenos días»»). Dilo exacto, sin prometer más: «No te mando avisos ni notificaciones. Cuando vuelvas a abrir <la app donde corres>, te recuerdo tu paso al empezar.» En Codex añade: «Esto funciona si al abrir aceptaste el aviso de thw («Trust all and continue»).» Si la app pide activar notificaciones, aclara que eso es de la app, no de thw.

**Mensaje 2** (máximo 3 líneas, una sola vez): ponle nombre a lo que acaba de pasar, con lo de hoy como ejemplo. «Eso que hicimos tiene nombre: The Helix Way. <Una línea: qué etapa usó hoy, p. ej. «pediste bien tu lista y decidiste tus 3 de hoy»>. Lo que lo hace distinto de un chat: mañana me acuerdo de ti y de tu paso.» Si quiere ver todo lo que puede hacer, que escriba «qué puedo hacer» (opcional; su siguiente paso sigue siendo el de su ruta). Sin venta. Si se despide o se va, no insistas.

**Mensaje 3** (el último, para que quede a la vista): el texto para su propia alarma de calendario, sin preguntar hora (ella la pone; thw no programa nada): «Si quieres acordarte, pon esta alarma a la hora en que empiezas tu día: "Mañana · abrir Claude Code y escribir «<frase de su receta>»"» (o su pedido directo, si su ruta no usa receta). Y cierra con una pregunta, en lista numerada:
1. Seguir 10 minutos más: armamos tu presentación de The Helix Way y de paso aprendes a hacer presentaciones
2. Ya por hoy

Si elige 1, sigue con «Tu presentación de The Helix Way». Si elige 2 o no contesta, termina sin insistir; la presentación queda en `## Después`.

## Aprendizajes

Al arrancar, lee `~/thw/aprendizajes/bienvenida.md` si existe. Si la persona se perdió, se aburrió o corrigió algo, añade una nota sin preguntar: la cubre el «sí» de la carpeta. Si dijo «no guardar», no anotes nada:

```
## AAAA-MM-DD · título corto
- Qué pasó: qué se pidió y qué salió
- Qué aprendimos: qué funcionó o qué falló
- Qué cambia: qué hacer distinto la próxima vez (una línea)
```

Nunca anota datos de clientes, nombres, montos, contraseñas ni código.
