---
name: revision-semanal
description: Úsalo una vez por semana, o cuando sientas desorden — «revisión semanal», «ordena mi Linear», «ordena mis tareas», «revisa mis notas», «revisa mi vault», «qué tengo atorado», «tengo todo regado», «limpia mis pendientes», «cambia mis reglas». En 15 minutos revisa tus proyectos y tus notas contra tus propias reglas, te enseña qué se rompió, lo arregla con tu «sí» y sube al perfil lo que Claude aprendió de ti en la semana.
---

# revision-semanal

## Qué es

El mantenimiento del sistema: 15 minutos, una vez por semana. Sin esto, los proyectos y las notas se desordenan en tres semanas y la persona deja de confiar en ellos.

**Principio:** primero se enseña, después se arregla. Nada se mueve, archiva o cancela sin «sí». Nunca se borra.

## Antes de empezar

1. Lee `~/thw/reglas/tareas.md` (o `linear.md`, su nombre de antes) y `~/thw/reglas/vault.md` (si no existen, cópialas de `../proyecto/reglas/` con «sí»). Los números de «Mis números» mandan sobre los de este skill.
2. Lee `~/thw/aprendizajes/revision-semanal.md` y la revisión anterior (`~/thw/bitacora/*-ciclo.md`), si existen.
3. Revisa qué gestor se usa con `../proyecto/gestores.md`; ahí está cómo se llama cada cosa en Linear, Plane y Todoist. Sin gestor, la parte 1 se hace sobre `~/thw/proyectos/*/proyecto.md`, `~/thw/tablero.md` y `~/thw/SEGUIMIENTO.md`.

## Parte 1 · Proyectos y tareas

Solo lectura. Busca estas fallas:

| # | Falla | Cómo se detecta | Arreglo que se ofrece |
|---|---|---|---|
| 1 | Tarea sin proyecto, o proyecto sin área | Tarea sin proyecto o sin etiqueta `area:`; proyecto sin línea «Área». La tarea que se repite no necesita proyecto. Sin gestor, el área de una tarea es la de su proyecto | Asignarlo, o mandarla a `inbox/` si era una idea |
| 2 | Tarea sin «hecho cuando…» | Descripción sin casillas | Escribirlas con la persona, o cancelar |
| 3 | Tiempo vencido | Tarea en curso que ya pasó su `tiempo:` desde que se creó, sin fecha límite futura | Volver a apostar con fecha nueva, o cancelar |
| 4 | Demasiados proyectos en curso | Más que tu tope | Elegir cuál se pausa o se cierra |
| 5 | Demasiadas urgentes | Más que tu tope | Elegir cuáles bajan |
| 6 | Proyecto sin meta, métrica o fecha | Campos vacíos | Llenarlos con `thw:proyecto` |
| 7 | Sin movimiento hace mucho | Tarea candidata (Backlog) más vieja que tu número de días, o proyecto en curso sin ninguna tarea creada, cambiada o cerrada en ese tiempo | Archivar la tarea; el proyecto: pausar, cerrar o darle una tarea para esta semana |
| 8 | Cerrada sin evidencia | Cerrada sin enlace, archivo o captura | Pedir la evidencia o reabrir |
| 9 | Revisiones vencidas | Tareas «Revisar si sirvió» o renglones de `SEGUIMIENTO.md` con fecha pasada | Preguntar: sirvió / a medias / no sirvió |
| 10 | Cupo del plan gratis | Llega al número de «Avisa al llegar a» en `../proyecto/gestores.md` | Archivar lo cerrado; en Todoist, archivar un proyecto terminado |

El tiempo de una tarea se mide desde la fecha de creación, no desde el último cambio: editar una tarea no la rejuvenece.

Sin gestor, lo mismo se lee de `~/thw/proyectos/*/proyecto.md`: `Madurez:` del proyecto y los bloques de tarea (fecha de creación, `tiempo:`, `urgente:`, «Hecho cuando» y «Evidencia»).

## Parte 2 · Vault

Revisa `~/thw`:

| # | Falla | Cómo se detecta | Arreglo que se ofrece |
|---|---|---|---|
| 1 | Inbox vencido | Archivos en `inbox/` sin cambios en más días que tu número | Uno por uno: tarea / nota / archivo |
| 2 | Borrador abandonado | `estado: borrador` sin tocar en más días que tu número | Archivar, o marcar vigente |
| 3 | Nota sin estado | Sin `estado:` en la primera línea. Solo aplica a `proyectos/` y `areas/` | Ponerlo |
| 4 | Fuera de lugar | Archivos sueltos en la raíz de `~/thw` (fuera de los que crea `thw:setup` en su Paso 1, `convivencia.md`, `memoria.md`, `progreso.md`, `SEGUIMIENTO.md` e `instrucciones-claude.md`) o en una carpeta que no toca (las que sí tocan son las de `thw:setup`, Paso 1, con `proyectos/` y `areas/`) | Moverlos; si son muchos, «ordena mis archivos» |
| 5 | Nota zombie | Dice «pendiente» o «en curso» y su tarea o proyecto ya está cerrado | Actualizarla o archivarla |
| 6 | Dato duplicado | Lo mismo escrito en dos notas | Dejar uno y enlazar |
| 7 | Recurso vencido | «Vigente hasta» con fecha pasada | Renovar o archivar |
| 8 | Dato sensible | Algo que parece contraseña, cuenta o dato de cliente | Avisar y proponer quitarlo |

Una nota vieja no es una falla. Solo cuenta si ya no es cierta o ya no se usa.

## Parte 3 · Enseñar y arreglar

1. Enseña un resumen de un vistazo: cuántas fallas por tipo y un semáforo (verde: 0 a 3 · amarillo: 4 a 10 · rojo: más de 10). Cada tarea, proyecto o archivo con falla cuenta una.
2. Empieza por lo que más duele: topes rebasados y tiempos vencidos.
3. Arreglos iguales se agrupan en un solo «sí» («archivar estas 6 de backlog»). Decisiones de verdad (qué proyecto se pausa) van una por turno, de opción múltiple.
4. Si son más de 10, arregla las 10 más importantes y deja el resto anotado para la semana siguiente. La revisión dura 15 minutos, no una tarde.

## Parte 4 · Lo que Claude aprendió

1. Lee las entradas de esta semana en `~/thw/aprendizajes/`.
2. Lo que se repite en dos skills o más, propón subirlo a `~/thw/memoria.md` («Cómo me gusta trabajar»), con «sí».
3. **Regla rota tres semanas seguidas:** revisa las tres últimas revisiones. Si la misma regla aparece en las tres, no insistas. Pregunta: cambiar el número / quitar la regla / dejarla y probar otra semana. Las reglas que no son de la persona no se cumplen.
4. Si pide cambiar un número, cámbialo en «Mis números» de `~/thw/reglas/` y anota la fecha junto al número.

## Parte 5 · La semana que viene

Pregunta las 3 tareas de la semana que viene, sugiriendo de lo que hay en curso. Guarda la revisión como entrada de ciclo en `~/thw/bitacora/AAAA-MM-DD-ciclo.md` con la plantilla `templates/revision-semanal.md` (con «sí»). Ese archivo es lo que apaga el aviso de «revisión vencida».

## Cierre

Tres líneas: qué se arregló (número), qué quedó para la próxima, y las 3 de la semana.

## Aprendizajes

Si la persona corrigió una detección («eso no es una falla») o un arreglo, con su «sí» añade a `~/thw/aprendizajes/revision-semanal.md`:

```
## AAAA-MM-DD · título corto
- Qué pasó: qué se pidió y qué salió
- Qué aprendimos: qué funcionó o qué falló
- Qué cambia: qué hacer distinto la próxima vez (una línea)
```

Nunca anota datos de clientes, nombres, montos, contraseñas ni código.
