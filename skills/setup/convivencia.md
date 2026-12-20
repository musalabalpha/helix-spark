# Convivencia: cuando la computadora ya tiene skills

thw no borra nada de nadie. Detecta, pregunta y apaga solo con «sí», de forma que se pueda deshacer.

## 1 · Detectar (solo lectura)

Corre `sh "${CLAUDE_PLUGIN_ROOT}/skills/setup/skills-ajenos.sh"` (si la variable no existe, busca el script dentro de la carpeta del plugin thw). Cada línea trae origen, nombre, carpeta y descripción de un skill que no es de thw.

Hay **choque** cuando un skill ajeno con otro nombre hace el mismo trabajo que uno de thw. Un skill con el mismo nombre que uno de thw no se pregunta: es copia vieja y gana el de thw (regla siempre activa); con el «sí» de la persona, muévelo a `skills-viejos/` junto a donde estaba.


- nombre distinto pero la descripción dice lo mismo (un «cierre de sesión» frente a `thw:wrap-it-up`, «arranque del día» frente a `thw:buenos-dias`).

Juzga por la descripción, no solo por el nombre. Ante la duda, no es choque. Si ya existe `~/thw/convivencia.md`, omite los skills que ya tienen fila: solo se pregunta por los nuevos. Lee también `~/.claude/CLAUDE.md` y el `CLAUDE.md` del proyecto si existen: anota las líneas que contradigan una regla de thw. No los edites.

## 2 · Enseñar

Sin choques: dilo en una línea y sigue.

Con choques, una tabla de 5 filas como máximo (si hay más, agrúpalas por origen y di «…y N más»):

| Tuyo | De thw | Qué hacen los dos |
|---|---|---|
| `wrap-it-up` (personal) | `thw:wrap-it-up` | Cerrar la sesión y guardar lo pendiente |

Explica en una línea por qué importa: con dos skills para lo mismo, Claude escoge uno por su cuenta, o carga los dos.

## 3 · Elegir, uno por uno

Por cada choque, pregunta con opciones numeradas. La primera opción es la recomendada:

1. **Usar el de thw (recomendado)**: el tuyo se apaga; se puede encender después.
2. **Quedarme con el mío**: thw no toca nada y Claude usará el tuyo, salvo que pidas el de thw.
3. **Dejar los dos**: no se apaga nada; Claude escoge en cada caso.

Si son más de 3 choques, primero pregunta: decidir uno por uno / usar thw en todos / quedarme con los míos en todos.

## 4 · Apagar (solo con la opción 1)

Según el origen:

- **personal**: mueve la carpeta a `~/.claude/skills-apagados/<nombre>`. No la borres.
- **proyecto**: mueve la carpeta a `<proyecto>/.claude/skills-apagados/<nombre>`.
- **plugin**: un plugin trae varios skills, así que no se apaga por un skill suelto. Di cuáles trae y pregunta: apagar el plugin completo (`claude plugin disable <id>`) / dejarlo encendido. Si dice dejarlo, se trata como opción 3.

Después de mover, comprueba que la carpeta ya está en su nuevo lugar antes de decir «listo». Avisa que el cambio se nota al abrir una conversación nueva.

## 5 · Anotar

Cada decisión va a `~/thw/convivencia.md` (créalo si no existe):

```
# Convivencia

| Fecha | Skill ajeno | Origen | Decisión | Cómo deshacer |
|---|---|---|---|---|
| AAAA-MM-DD | wrap-it-up | personal | usar thw | mover ~/.claude/skills-apagados/wrap-it-up a ~/.claude/skills/ |
```

La columna Decisión lleva exactamente uno de estos tres textos: `usar thw`, `quedarme con el mío` o `dejar los dos` (el aviso de arranque ignora cualquier otro). Las opciones 2 y 3 también se anotan: así la regla siempre activa sabe cuál usar, y nadie vuelve a preguntar lo mismo.

Para deshacer, la persona dice «vuelve a encender mi <nombre>»: lee la fila, regresa la carpeta (o `claude plugin enable <id>`) y actualiza la fila.
