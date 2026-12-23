---
name: wrap-it-up
description: Úsalo cuando terminas una sesión de trabajo y quieres poder retomar mañana sin recontar toda la historia. También cuando vuelves a algo después de días y no recuerdas en qué quedó, o cuando alguien te pregunta "¿en qué va esto?" y tienes que reconstruirlo de memoria. Frase para llamarlo: «cierra el día».
---

# wrap-it-up

> **Proyecto de kit**: la carpeta en la que trabajas tiene un `contexto.md` que dice «Lo llena la skill `contexto`». Ahí el cierre va a `NOTAS.md` de esa carpeta: los mismos cuatro bloques, al final, con una línea `SIGUE:` que diga dónde retomar. No escribas también en `~/thw/bitacora/`.

## Qué es

Guarda el estado del trabajo para que tú mañana (o Claude en otra sesión) arranques sin volver a contar la historia.

**Principio:** el trabajo no se pierde por falta de esfuerzo, se pierde por falta de continuidad. Cinco minutos de cierre ahorran media hora de reconstrucción.

## Cuándo usarlo

- Terminas una sesión de trabajo, aunque no hayas terminado el trabajo.
- Vas a dejar algo parado varios días.
- Cierras el día y quieres saber mañana por dónde ibas.
- Algo se trabó y vas a dejarlo mientras se destraba.

**Cuándo NO:** para cada tarea chica que sí terminaste completa. Si no hay nada que retomar, no hay nada que cerrar.

## Qué produce — el cierre, siempre en este formato

| Parte | Qué contiene | Por qué |
|---|---|---|
| **Qué quedó** | Lo que quedó terminado, concreto, y lo que se decidió con su porqué | Para no rehacerlo ni volver a discutirlo |
| **Qué falta** | Lo pendiente en orden de importancia; si algo se trabó, con su causa y qué lo destraba | La lista con la que se arranca |
| **Qué te toca** | Lo que te toca a ti, y lo que esperas de otros, con fecha | Nada se queda esperando |
| **Dónde retomar** | Lo primero que se hace al volver, y dónde quedaron los archivos | Se arranca sin decidir |

Siempre el mismo formato. No lo cambies.

## Lo que casi todos saltan: la causa de lo que se trabó

«Se trabó el tema del proveedor» no sirve de nada mañana. Lo que se trabó va en **Qué falta**, con tres cosas:
1. Qué se trabó exactamente
2. Por qué (la causa, no el síntoma)
3. Qué lo destraba y quién puede hacerlo

Ejemplo malo: *«Falta información de costos.»*
Ejemplo útil: *«No puedo cotizar hasta tener el costo real del envío. Lo tiene la paquetería nueva en su tarifario. Un correo lo resuelve.»*

El segundo se destraba mañana. El primero se queda trabado un mes.

## Dónde se guarda

Un archivo por día: `~/thw/bitacora/AAAA-MM-DD.md`. Si cierras dos veces el mismo día, el segundo cierre va al final del mismo archivo. Lo anterior nunca se borra ni se edita. Cada cierre empieza con `# AAAA-MM-DD · tema` y sigue con los cuatro bloques de arriba. Enséñate la entrada y guárdala con tu «sí». Si `~/thw/` no existe, la crea tras tu «sí» y dice la ruta. Es carpeta personal: no hace falta git.

Si la sesión fue sobre un proyecto que tiene carpeta (`~/thw/proyectos/<nombre>/`), añade también al final de su `bitacora.md` una entrada corta: fecha · qué se hizo · qué se decidió y por qué · qué falta. Si cambió su siguiente paso, actualízalo en `tablero.md` (o en tu gestor).

Lo que siga vigente para siempre (una regla, una decisión) pasa además a `~/thw/memoria.md`, también con tu «sí».

## Qué quedó: concreto, no adjetivos

«Avanzamos bastante» no es algo que quedó. «Quedaron clasificadas 14 de 20 facturas» sí.

La prueba: si lees **Qué quedó** mañana, ¿sabes qué NO tienes que volver a hacer? Si no, escríbelo más concreto.

## Cerrar cuando algo salió mal

Un cierre honesto de un mal día vale más que uno bonito.

Si algo falló, va en **Qué quedó** como lo que es: *«Se probó el enfoque X y no funcionó porque Y.»* Eso es conocimiento ganado: evita que lo intentes otra vez en tres semanas.

**No maquilles el cierre.** El cierre es para ti mañana, y tú mañana necesita la verdad, no el reporte.

## Ponle nombre a la conversación

Al terminar, renombra la conversación para encontrarla después en la lista de la izquierda: «DD-mmm · tema» (por ejemplo, «02-dic · propuesta de diseño»). Busca entre tus herramientas una cuyo nombre contenga `set_session_title`: existe en la pestaña Code de la app de escritorio y en las sesiones remotas. Si no hay ninguna (terminal o chat normal), escribe el nombre en un bloque de código al final del cierre para que lo copies.

## Errores comunes

| Error | Qué pasa | Qué hacer |
|---|---|---|
| Cerrar solo cuando terminas | Justo el trabajo a medias es el que necesita cierre | Cierra al parar, no al terminar |
| «Qué quedó» en adjetivos | No sabes qué ya está hecho | Números y cosas concretas |
| Lo trabado sin causa ni quién lo destraba | Sigue trabado indefinidamente | Las tres cosas: qué, por qué, quién lo suelta |
| «Qué falta» sin orden | Mañana pierdes 20 minutos decidiendo | Ordénalo, marca lo primero |
| Sin «Dónde retomar» | Retomas y primero tienes que decidir | Déjalo escrito |
| Cierre maquillado | Te mientes a ti mismo con evidencia escrita | Lo que salió mal también se guarda |

## Cómo se conecta

- La primera vez que la persona cierra con este skill, da la mini-lección «Cerrar bien» y su logro, según `ensenanza.md` (carpeta `skills/setup` del plugin thw).

`contexto` → `descargar` → `decidir` → tu aprobación → `aterrizar` → **`wrap-it-up`**

`buenos-dias` abre el día y `wrap-it-up` lo cierra: lo que dejas en «Dónde retomar» es lo primero que ve el arranque de mañana.

`wrap-it-up` alimenta a `contexto`: lo que aprendes de cómo trabajas y de lo que se traba seguido es contexto que vale mantener. Si lo mismo se trabó en tres cierres, eso ya no es un tropiezo, es un problema de proceso.

Si en la sesión salió una tarea que se repite y no es proyecto todavía, ponla en **Qué falta** como propuesta: «Proyecto sugerido: <nombre>, que entregaría <qué>». Así la sugerencia no se pierde aunque no la aceptes en el momento.

## Cómo aprende este skill

- **Antes de empezar**, lee `~/thw/aprendizajes/wrap-it-up.md` si existe y aplica lo que diga.
- **Al terminar**, si te corrigieron («así no, hazlo así») o algo funcionó y vale repetirlo, propón una entrada. Enséñala y añádela solo con tu «sí». Si el archivo no existe (o `~/thw/`), lo crea tras tu «sí», te dice la ruta y usa este formato:
  ```
  ## AAAA-MM-DD · título corto
  - Qué pasó: qué se pidió y qué salió
  - Qué aprendimos: qué funcionó o qué falló
  - Qué cambia: qué hacer distinto la próxima vez (una línea)
  ```
- Nunca anotes datos de clientes, nombres, montos, contraseñas ni código.
