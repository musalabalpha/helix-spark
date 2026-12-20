---
name: contexto
description: Úsalo cuando la IA no te conoce y tienes que re-explicarle en cada conversación quién eres, a qué te dedicas, cómo llamas a las cosas o con quién trabajas. También cuando sus respuestas suenan genéricas, inventan procesos que no existen, o usan palabras que tú no usas. Frase para llamarlo: «arma mi contexto».
---

# contexto

> **Proyecto de kit**: la carpeta en la que trabajas tiene un `contexto.md` que dice «Lo llena la skill `contexto`». Ahí haz las mismas preguntas pero guarda en ese `contexto.md` (es el que carga el proyecto al abrirlo) y no en `~/thw/memoria.md`. Fuera de esa carpeta no se verá: dilo en una línea.

## Qué es

Tu perfil, escrito una vez, que la IA lee antes de trabajar. Vive en `~/thw/memoria.md`. Se levanta una vez y se mantiene vivo.

**Principio:** una IA sin contexto te da respuestas de manual. Con contexto te da respuestas para ti.

## Cuándo usarlo

- Empiezas a trabajar con IA y no le has dicho nada de lo que haces.
- Te descubres re-explicando lo mismo cada conversación.
- Las respuestas están bien escritas pero no sirven: usan palabras que tú no usas, asumen procesos que no tienes.
- Cambió algo importante (precio, proyecto, forma de trabajar).

**Cuándo NO:** para una pregunta suelta que no depende de ti ("cómo se calcula el IVA"). No cargues contexto para eso.

## Antes de cargar nada: la regla de datos

Todo lo que entra a `memoria.md` lo lee Claude en cada pedido.

- **Entra:** lo público, tus procesos, vocabulario, plantillas y documentos propios.
- **No entra:** datos de clientes, código fuente, contraseñas. Si la tarea los trae, van con corchetes: [CLIENTE], [MONTO], [CONTRATO].

## Qué contiene

| Bloque | Qué va | Qué resuelve |
|---|---|---|
| **Quién eres** | A qué te dedicas, cómo ganas dinero, para quién trabajas | Deja de proponerte tácticas de otro oficio |
| **Oferta** | Qué vendes o haces, precios, condiciones, qué NO haces | Deja de prometer lo que no ofreces |
| **Tipos de cliente** | Qué tipos atiendes, qué les duele, objeciones típicas. Sin nombres | Tus correos dejan de sonar a plantilla |
| **Proyectos** | En qué estás ahora, qué sigue, dónde se traba | Los planes sí se pueden ejecutar |
| **Vocabulario** | Cómo llamas a las cosas | Deja de inventar nombres |
| **Reglas y límites** | Qué no haces, qué requiere permiso, restricciones legales | No te propone lo que no puedes hacer |
| **Documentos fuente** | Tus políticas, guías y plantillas. Nada con datos de clientes | Te cita en vez de suponer |

## Cómo levantarlo

**Antes de preguntar,** Claude busca lo que ya existe en `~/thw/` y lo que le adjuntes. Luego pregunta solo lo que falte: máximo 3 preguntas, una a la vez. Lo que siga sin respuesta queda `[FALTA]`.

1. **Empieza por donde duele.** No documentes toda tu vida. Documenta el área donde vas a usar IA primero.
2. **Una fuente a la vez.** Un documento real vale más que media hora de descripción de memoria.
3. **Pega lo que ya existe.** Un brochure, una lista de precios o una política escrita es tu primer bloque. No lo reescribas.
4. **Marca lo que no sabes.** "No tengo proceso escrito de cobranza" es contexto útil: la IA deja de asumir que existe.
5. **Actualízalo cuando cambie algo.** Precio nuevo, cliente nuevo, regla nueva.
6. **Anota los choques.** Si un documento dice algo distinto de lo que haces hoy, vale lo de hoy y la diferencia va con `[CONFIRMAR]`. Entre dos documentos, vale el más reciente.
7. **Guárdalo.** Enseña el cambio y, con tu «sí», va a `~/thw/memoria.md`. Si no existe `~/thw/`, la crea tras tu «sí» y te dice la ruta. La memoria lleva 4 partes (Quién soy · Reglas · Decisiones vigentes · Pendientes), cada línea con su fecha, y máximo 30 líneas: lo demás va por tema a `~/thw/memoria/<tema>.md` y `memoria.md` lo enlaza en una línea («Precios: memoria/precios.md»). Una línea que ya no aplica no se borra: pasa a `~/thw/memoria-archivo.md` con la fecha de hoy.
8. **Que Claude lo lea siempre.** En Claude Code no hay que hacer nada: el plugin le pasa el perfil a Claude al abrir cada conversación. En Codex pasa lo mismo si al abrir aprobaste el aviso de thw («Trust all and continue»); si no, con tu «sí», añade a `~/.codex/AGENTS.md` la línea «Al empezar cada conversación, lee ~/thw/memoria.md y úsala para adaptar tus respuestas; no lo recites.»

**Criterio de suficiente:** la IA produce algo que tú reconocerías como "así trabajo yo". Si todavía suena a folleto genérico, falta contexto.

## Errores comunes

| Error | Qué pasa | Qué hacer |
|---|---|---|
| Volcar todos tus archivos | La IA se pierde y usa el equivocado | Carga solo lo del área en que vas a trabajar |
| Describirte como quisieras ser | Los planes no se pueden ejecutar | Documenta cómo trabajas hoy, con sus trabas |
| Escribirlo una vez y no tocarlo | Al mes trabaja con precios viejos | Revísalo cuando cambie algo importante |
| Omitir las reglas y límites | Te propone cosas que no puedes hacer | Escribe qué no se puede |
| Meter datos de clientes «para que entienda mejor» | Rompe la regla de datos | Tipos de cliente, nunca clientes con nombre |

## Cómo se conecta

`contexto` es la base de todo lo demás. Se levanta primero y los otros lo consultan:
`contexto` → `descargar` → `decidir` → tu aprobación → `aterrizar` → `wrap-it-up`

## Cómo aprende este skill

- **Antes de empezar**, lee `~/thw/aprendizajes/contexto.md` si existe y aplica lo que diga.
- **Al terminar**, si te corrigieron («así no, hazlo así») o algo funcionó y vale repetirlo, propón una entrada. Enséñala y añádela solo con tu «sí». Si el archivo no existe, lo crea con este formato:
  ```
  ## AAAA-MM-DD · título corto
  - Qué pasó: qué se pidió y qué salió
  - Qué aprendimos: qué funcionó o qué falló
  - Qué cambia: qué hacer distinto la próxima vez (una línea)
  ```
- Nunca anotes datos de clientes, nombres, montos, contraseñas ni código.
