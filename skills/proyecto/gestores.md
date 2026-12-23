# Gestores de tareas

thw trabaja con uno de estos: **Linear, Plane o Todoist**. Sin gestor, todo vive en `~/thw`.

## Cuál se usa

1. Lee «Mi gestor» en `~/thw/reglas/tareas.md`. Si solo existe `~/thw/reglas/linear.md` (el nombre de antes), esas son las reglas y el gestor es Linear.
2. Si no dice cuál y responde un solo gestor, usa ese. Si responden dos o más, pregunta una vez cuál. Con «sí», anótalo en «Mi gestor».
3. Si el gestor anotado no responde, dilo en una línea y guarda en `~/thw`. No escribas en otro gestor por tu cuenta y no insistas en instalarlo.

Un solo gestor a la vez: con dos, nadie sabe cuál está al día. Cambiar de gestor no mueve lo viejo; pregunta antes de copiar algo.

## Cómo se llama cada cosa

| En thw | Linear | Plane | Todoist |
|---|---|---|---|
| Proyecto | Proyecto | Proyecto | Proyecto |
| Proyecto en curso | Estado In Progress | `Madurez: Acordado` o `Midiendo la base` en su `proyecto.md` | Igual que Plane |
| Ficha del proyecto | Descripción del proyecto | Descripción del proyecto | `~/thw/proyectos/<nombre>/proyecto.md`; en Todoist va solo el nombre |
| Meta | Milestone | Milestone; si no está disponible, en la descripción | En `proyecto.md` |
| Tarea | Issue | Work item | Tarea |
| «Hecho cuando…» | Casillas en la descripción | Casillas en la descripción | Lista con guiones en la descripción; cuenta como casillas |
| Área y tiempo | Etiquetas `area:nombre`, `tiempo:…` | Igual; si las etiquetas son por proyecto, créalas en cada proyecto al crear su primera tarea | Igual |
| Urgente o alta | Urgent, High | Urgent, High | p1, p2 |
| Candidata | Backlog | Backlog | Sin la etiqueta `en-curso` |
| En curso | Todo, In Progress | Todo, In Progress | Con la etiqueta `en-curso` |
| Cerrada | Done | Done | Completada, con la evidencia en un comentario |
| Cancelada | Canceled, con el porqué | Cancelled, con el porqué | Completada, con un comentario «Cancelada: por qué» |
| Archivada | Archivada | Archivada; si no se puede, Cancelled con el porqué | Completada, con un comentario «Archivada: por qué» |
| Tarea que se repite | Tarea recurrente | Si no se puede desde aquí, dilo y da el texto para ponerla en su calendario | Fecha que se repite |

Si a una herramienta le falta algo de esta tabla, dilo en una línea y guarda ese dato en `proyecto.md`. No inventes un campo.

- **Proyecto en curso con Plane o Todoist.** Manda `Madurez:` en `~/thw/proyectos/<nombre>/proyecto.md`; al arrancar, pausar o cerrar un proyecto, cámbiala ahí. Un proyecto del gestor sin `proyecto.md` cuenta como en curso si tiene alguna tarea en curso: dilo y ofrece crearle su `proyecto.md`.
- **Tarea que se repite** (la de un área o la de tu ritmo, como la revisión semanal). No necesita proyecto: la guardia de «Tarea» no la frena y la revisión semanal no la marca. Si el gestor exige proyecto y todavía no hay dónde ponerla, déjala en `area.md` y da el texto para su calendario.
- **Revisión semanal.** Esta tabla vale igual al revisar: en Todoist, una tarea completada con comentario «Cancelada:» o «Archivada:» no es una cerrada sin evidencia. Con Plane o Todoist revisa también `~/thw/proyectos/*/proyecto.md`: ahí están `Madurez:` y los proyectos que esperan lugar.
- **Bandeja de entrada de Todoist (Inbox).** Es de la persona, y no es `~/thw/inbox/`. No cuenta para los 5 proyectos del plan gratis. En la revisión semanal no la revises tarea por tarea ni marques fallas ahí: solo di cuántas tareas tiene. Las «Revisar si sirvió» sí se revisan, estén donde estén.
- **Etiquetas en Todoist.** Cambiar las etiquetas de una tarea las reemplaza todas. Al poner o quitar `en-curso`, manda la lista completa: `area:`, `tiempo:` y las demás que ya tenga.
- **Enlace en Todoist.** Todoist no devuelve el enlace de lo que creas. Ármalo con el id: `https://app.todoist.com/app/project/<id>` para un proyecto y `https://app.todoist.com/app/task/<id>` para una tarea.

## Plan gratis (revisado el 23-dic-2026)

| Gestor | Tope | Avisa al llegar a |
|---|---|---|
| Linear | 250 tareas activas | 200 |
| Plane | 12 personas por espacio | — |
| Todoist | 5 proyectos personales activos y 300 tareas activas por proyecto | 5 proyectos o 250 tareas en uno |

En Todoist, los proyectos que ya tenía la persona cuentan para los 5. Si no cabe otro, ofrece: archivar uno en Todoist / dejar el nuevo en espera. En espera se queda en `~/thw` como `Por probar` (o como idea en `inbox/`), sin proyecto en Todoist; para arrancarlo, primero se libera un lugar.
