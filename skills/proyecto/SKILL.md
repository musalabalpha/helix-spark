---
name: proyecto
description: Úsalo para crear o registrar algo de trabajo con su plantilla — «nuevo proyecto», «crea una tarea», «quiero empezar X», «registra esta decisión», «guarda este recurso», «tengo un área nueva», «pon esto en Linear», «pásalo a Plane», «agrégalo a Todoist». Crea áreas, proyectos, tareas, decisiones y recursos completos y revisa tus reglas antes de crear. Con Linear, Plane o Todoist conectado los crea ahí; sin gestor, en ~/thw.
---

# proyecto

## Qué es

Crea seis cosas, cada una con su plantilla (carpeta `templates/` de este skill):

| Qué | Cuándo | Dónde queda |
|---|---|---|
| **Área** | Una parte de tu vida o trabajo que se mantiene y no termina (salud, clientes, estudios) | `~/thw/areas/<nombre>/area.md` y su sección en `~/thw/ontologia.md` · con gestor, además la etiqueta `area:nombre` |
| **Iniciativa** | Una meta de meses con número: verbo, de cuánto a cuánto y para cuándo | Una línea bajo su área en `~/thw/ontologia.md` |
| **Proyecto** | Algo con inicio, fin y dueño que sirve a una iniciativa | `~/thw/proyectos/<nombre>/proyecto.md` (con `bitacora.md` y `entregables/`), su línea en `ontologia.md` y su tarjeta en el tablero (tu gestor o `~/thw/tablero.md`) |
| **Tarea** | Un paso con resultado que se puede comprobar | Con gestor: tarea dentro del proyecto · sin gestor: un bloque en el archivo del proyecto |
| **Decisión** | Elegiste entre opciones y quieres acordarte por qué | `~/thw/proyectos/<proyecto>/AAAA-MM-DD-decision-tema.md`; si no es de un proyecto, en la carpeta de su área. Una línea en la bitácora del proyecto: qué se decidió y por qué |
| **Recurso** | Algo de un tercero, o material que sirve en más de un proyecto | Una fila en `~/thw/biblioteca/indice.md` (ficha de 5 campos) y, si es archivo, en `~/thw/biblioteca/<tipo>/` |

Nombres de carpetas y archivos: en minúsculas, sin acentos y con guiones (`proyectos/sitio-nuevo/`); los archivos sueltos llevan la fecha del día en que se crean (`2026-03-01-decision-hosting.md`). La línea `estado:` va solo en archivos, no en el gestor.

**Principio:** nada nace incompleto. Es más barato contestar una pregunta ahora que encontrar en tres semanas una tarea que nadie sabe qué era.

## Antes de crear

1. Lee `~/thw/reglas/tareas.md` (o `linear.md`, su nombre de antes) y `~/thw/reglas/vault.md`. Si no existen, cópialas de la carpeta `reglas/` de este skill (con «sí») y di que traen los números recomendados y que se pueden cambiar.
2. Lee `~/thw/aprendizajes/proyecto.md` si existe.
3. Revisa qué gestor se usa con `gestores.md` (en esta misma carpeta): ahí está cuál toca y cómo se llama cada cosa en Linear, Plane y Todoist. Sin gestor, todo va a `~/thw` y dilo en una línea.
4. **Busca antes de crear.** Si ya existe un proyecto, tarea o recurso parecido, enséñalo y pregunta: usar ese / crear uno nuevo.

## Cómo llenar la plantilla

- Llena tú todo lo que se pueda deducir de la conversación y del perfil. Pregunta solo lo que falte, una pregunta por turno, de opción múltiple cuando se pueda.
- Si la persona trae una idea sin forma, primero `thw:descargar`. Si todavía no decide, `thw:decidir`.
- Enseña la plantilla llena y espera el «sí» antes de crear.

## Guardias

Antes de crear, revisa. Si algo falla, no lo crees: di cuál regla y ofrece el arreglo.

| Al crear… | Debe tener | Si falta |
|---|---|---|
| Tarea | Proyecto (la tarea que se repite de un área o de tu ritmo no lo necesita), «hecho cuando…» con al menos una casilla comprobable, y tiempo que merece | Pregunta lo que falta. Si no hay resultado comprobable, es una idea: ofrece guardarla en `~/thw/inbox/` |
| Proyecto | Área, iniciativa a la que sirve, dueño, entregable comprobable, KPI y fechas de inicio y fin | Pregunta lo que falta. Si no hay iniciativa, propón una en una línea (verbo, de cuánto a cuánto, para cuándo) y créala con su «sí». «Para qué», riesgo y fuera de alcance los propones tú; no se preguntan |
| Iniciativa | Área, verbo y número (de cuánto a cuánto) y fecha | Propón el número y la fecha, marcados como sugeridos |
| Proyecto nuevo en curso | Lugar bajo tu tope de proyectos en curso | Enseña los que están en curso y pregunta: cerrar uno / pausar uno / dejar el nuevo en espera |
| Tarea urgente o alta | Lugar bajo tu tope de urgentes | Enseña las urgentes y pregunta cuál baja |
| Área | Ritmo y una métrica | Propón un ritmo y una métrica, marcados como sugeridos, y pregunta si van |
| Decisión | Qué se descartó y fecha para revisar si sirvió | Pregunta lo que falta |
| Cualquier cosa | Sin contraseñas, cuentas ni datos de clientes | Cambia el dato por [CLIENTE], [MONTO] o [CUENTA] |

«Meta comprobable» quiere decir que otra persona podría ver si se cumplió. «Mejorar mis ventas» no; «3 clientes nuevos antes del 30 de marzo» sí.

## Crear con gestor

Los nombres de aquí son los de Linear; para Plane y Todoist, tradúcelos con la tabla de `gestores.md`.

- Área: crea la etiqueta `area:nombre` si no existe. La tarea que se repite va como tarea recurrente.
- Proyecto: con la plantilla en la descripción (ahí va la línea «Área»). La meta va como milestone. La etiqueta `area:nombre` va en cada tarea del proyecto.
- Tarea: dentro del proyecto, con la plantilla en la descripción y la etiqueta `tiempo:noche`, `tiempo:semana` o `tiempo:ciclo` (créalas si no existen). La fecha límite sale del tiempo que merece.
- Un proyecto o un área nuevos siempre llevan su «sí». Para tareas dentro de un proyecto ya aprobado manda «Mis números» en `reglas/tareas.md`: si dice «solo lee y propone», cada tarea lleva su «sí».
- Al terminar, da el enlace de lo creado.

## Crear sin gestor

- Proyecto: la carpeta `~/thw/proyectos/<nombre>/` con `proyecto.md` (plantilla), `bitacora.md` vacía con su título y `entregables/`. Sus tareas van dentro de `proyecto.md`, un bloque por tarea. Añade su línea en `ontologia.md` y su fila en `tablero.md`.
- «En curso» es `Madurez: Acordado` o `Midiendo la base`; «urgente» es `urgente: sí` en el bloque de la tarea. Los topes se cuentan así.
- Al cerrar una tarea: marca la casilla y llena «Evidencia».

## Cerrar una tarea

Una tarea se cierra con evidencia: pide el enlace, archivo o captura, márcalo en «cómo se comprueba» y luego ciérrala. Sin evidencia, pregunta: falta poco (se queda abierta) / ya no se va a hacer (se cancela, con una línea de por qué).

## Cierre

Dos líneas: qué se creó y dónde (enlace o ruta), y la siguiente acción.

Si se creó un proyecto o una decisión, propone con «sí» su revisión: con gestor, una tarea con fecha «Revisar si sirvió: …»; sin gestor, un renglón en `~/thw/SEGUIMIENTO.md` con el formato que lee `thw:buenos-dias`: `- [ ] AAAA-MM-DD (revisar) · <qué> · <cómo se nota que sirvió>`.

## Aprendizajes

Si la persona corrigió una plantilla, un campo o una guardia, con su «sí» añade a `~/thw/aprendizajes/proyecto.md`:

```
## AAAA-MM-DD · título corto
- Qué pasó: qué se pidió y qué salió
- Qué aprendimos: qué funcionó o qué falló
- Qué cambia: qué hacer distinto la próxima vez (una línea)
```

Nunca anota datos de clientes, nombres, montos, contraseñas ni código.
