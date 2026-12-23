# Momentos de enseñanza

Mientras thw configura, la persona aprende. Tres piezas, en este orden: **mini-lección → logro → puerta a ayuda** (la puerta, solo en lo difícil).

Este archivo y `ayuda.md` viven en la carpeta `skills/setup` del plugin `thw`. Si no los encuentras, búscalos con `find ~/.claude/plugins "${CODEX_HOME:-$HOME/.codex}/plugins" -path "*thw*/skills/setup" 2>/dev/null`. Si aun así no están, sigue con el paso sin lecciones y no lo menciones.

## Reglas

- **Una mini-lección por momento**, máximo 5 líneas, con un ejemplo de su vida (usa su perfil si existe). Nunca dos seguidas.
- **Va en la espera:** mientras algo se instala o se crea. Si no hay espera, al terminar el paso.
- **Se puede saltar:** si dice «ya sé» o «sáltate las explicaciones», no vuelvas a darlas y anótalo en `## Ajustes` de `progreso.md` (`Lecciones: no`). Si esa línea ya existe, no des lecciones.
- **Sin examen.** No preguntes «¿entendiste?». Termina con lo que ya puede hacer.
- **Respeta las reglas del skill que te llamó:** rutas completas (`/Users/nombre/thw`, nunca con `~`) y máximo un comando nuevo por mensaje. Si el mensaje ya trae un comando, la acción de la lección no puede ser otro.

- **Si pregunta qué es una pieza** (área, proyecto, memoria, receta…): contesta con su ficha de `catalogo.md` (en `~/thw`; si no está, en `skills/setup/estructura` del plugin) y ofrece abrir `catalogo.html`.

## 1 · Mini-lecciones

| Momento | Concepto | Idea en una línea | Cuenta para |
|---|---|---|---|
| Primera tarea real | Skill | Un skill es una receta que Claude sigue igual cada vez; el que acabas de usar es uno. | Responde |
| Crear la carpeta thw | Contexto | Claude no recuerda nada entre conversaciones; lo que guardas en tu carpeta thw es lo que sí sabe de ti. | Recuerda |
| Primer `wrap-it-up` | Cerrar bien | Guardar al final de cada sesión hace que la siguiente empiece donde te quedaste. | Recuerda |
| Conectar tu gestor | Conector (MCP) | Un conector le da a Claude manos en otra app: leer y mover tus tareas, siempre con tu «sí». | Actúa |
| Primera página con `github` | Publicar | Tu trabajo queda respaldado en GitHub y, si quieres, publicado en internet; cada cambio queda guardado y se puede deshacer. | Actúa |
| Instalar Obsidian | Bóveda | Tus notas son archivos de texto en tu computadora; Obsidian solo los muestra bonito. Nadie te los puede quitar. | extra |
| Instalar dictado | Hablar en vez de escribir | Dictar es más rápido que teclear y da más contexto; más contexto = mejores respuestas. | extra |

Formato de la mini-lección:

> **Mientras se instala · <concepto>**
> <idea en 1-2 líneas> Ejemplo: <algo de su trabajo>.
> Desde hoy puedes: <una acción concreta>.

## 2 · Logros

**El día de la bienvenida (Bloques 1 a 5) los logros se anotan en silencio:** ni «✓ Aprendiste» ni niveles. Se anuncian desde el recorrido o desde otro skill, otro día.

Al terminar el momento, añade una línea en `## Aprendido` de `~/thw/progreso.md`. Si la bienvenida ya tuvo el «sí» de la carpeta, eso cuenta como permiso; si no, pide «sí» la primera vez; después, sin preguntar. Si el archivo no existe, créalo con el título `# Progreso` y esa sección. Nunca borres líneas que ya estén.

```markdown
## Aprendido
- AAAA-MM-DD · <concepto> · <nivel o extra>
```

Dilo en una línea, como un hecho, sin elogios: «✓ Aprendiste <concepto>».

**Niveles** (los de The Helix Way: Responde → Recuerda → Actúa → Opera → Evoluciona):

- **Responde:** ya tiene «Skill».
- **Recuerda:** ya tiene «Contexto» y «Cerrar bien».
- **Actúa:** ya tiene «Conector» o «Publicar».
- Las «extra» no cuentan para nivel. Opera y Evoluciona llegan después; no los anuncies.

Cuando llegue a un nivel nuevo, dilo una vez: «Ahora estás en nivel <nivel>: Claude ya puede <qué cambia>».

## 3 · Puerta a ayuda

Temas que la abren (cada uno es un tema):

- Conectar tu gestor de tareas.
- Conectar GitHub.
- Su primera automatización (algo que corra solo).
- Dos intentos fallidos seguidos en el mismo paso.
- Pide algo que thw no hace (un agente propio, conectar sistemas de su empresa).

Ofrece dos caminos, en este orden, como lista numerada:

1. **Seguir con la guía:** sigue tú, paso a paso. (Siempre primero: thw funciona sin pagar nada.)
2. **Sesión con una persona:** usa el texto y el enlace de `ayuda.md`, tal cual.

Reglas de la puerta:

- **Máximo una oferta por conversación**, y una sola vez por tema en total. Si dice que no, anótalo en `## Ajustes` (`Ayuda: no <tema>`) y no la vuelvas a ofrecer para ese tema.
- Antes de ofrecerla, lee `## Ajustes` de `progreso.md`: no la repitas.
- Nunca en medio de un error sin resolver: primero intenta arreglarlo, después ofreces.
- Sin presión: nada de «oferta», «solo hoy» ni precios inventados. Si `ayuda.md` no trae enlace, no ofrezcas la opción 2.
