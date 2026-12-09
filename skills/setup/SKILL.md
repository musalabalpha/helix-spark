---
name: setup
description: Úsalo la primera vez que instalas este plugin, o cuando quieras preparar tus herramientas para trabajar con The Helix Way — «prepárame la compu», «instala Obsidian», «quiero dictar en vez de escribir», «conecta Linear», «setup». Crea tu carpeta ~/thw, deja Obsidian abierto en ella, instala una app de dictado y conecta Linear. Paso por paso y con tu «sí» antes de descargar o conectar algo. Frase para llamarlo: «prepara mis herramientas».
---

# setup

## Qué es

Prepara tu computadora para usar los skills de `thw`. Son cuatro piezas y cada una es opcional:

| Pieza | Para qué |
|---|---|
| Carpeta `~/thw` | Donde los skills guardan tu perfil, bitácora, planes y seguimiento. |
| Obsidian | Para ver y editar esa carpeta como un cuaderno. Gratis para uso personal. |
| Dictado | Para hablarle a Claude en vez de escribir. |
| Linear | Para llevar tus proyectos y tareas, y que Claude los lea y los mueva. |

## Reglas

1. **Una pieza a la vez.** Antes de cada una di qué vas a hacer, qué se descarga y de dónde. Espera el «sí».
2. **Solo fuentes oficiales.** Las páginas de abajo, o Homebrew en Mac y winget en Windows. Nada de sitios de terceros.
3. **Nunca pidas contraseñas en el chat.** Las cuentas se crean y se inician en la app o en el navegador, por la persona.
4. **No muevas ni borres nada** de lo que ya tenga la persona. Si ya existe la carpeta o la app, dilo y sigue con la siguiente pieza.
5. Si un comando falla, di dónde, por qué y el arreglo. Si no hay arreglo seguro, deja el enlace de descarga para hacerlo a mano.
6. **Enseña mientras instalas.** Sigue `ensenanza.md` (en esta misma carpeta): una mini-lección en la espera de cada paso, el logro al terminarlo y, solo en lo difícil (Linear, dos errores seguidos), la puerta a ayuda.

## Paso 0 · Revisar qué hay

Pregunta el sistema (Mac o Windows) o detéctalo. Revisa si ya existen `~/thw`, Obsidian, Wispr Flow, Handy y la conexión a Linear (`claude mcp list`). Enseña una tabla corta: ya está / falta.

Si `claude mcp list` ya trae un servidor llamado `linear`, el paso 4 se salta: ya está conectado.

**Skills que ya tiene.** Sigue `convivencia.md` (en esta misma carpeta): detecta los skills que hacen lo mismo que thw, recomienda el de thw y deja que la persona elija en cada uno; si ya decidió algunos (`~/thw/convivencia.md`), solo pregunta por los nuevos. Nunca borres un skill ajeno.

## Paso 1 · Carpeta ~/thw

Con «sí», crea:

```
~/thw/
├── inbox/             (ideas y cosas sueltas)
├── bitacora/
├── planes/
├── recursos/
├── prompts/
├── revisiones/
├── reglas/            (tus reglas; las llena thw:bienvenida o thw:proyecto)
├── learnings/
├── archivo/
└── SEGUIMIENTO.md     (con el título «# Seguimiento»)
```

No crees `perfil.md`: lo crea `thw:bienvenida` o `thw:contexto`.

## Paso 2 · Obsidian

- Mac: `brew install --cask obsidian` si hay Homebrew; si no, https://obsidian.md/download
- Windows: `winget install Obsidian.Obsidian`; si no hay winget, https://obsidian.md/download

Después, la persona abre Obsidian → «Open folder as vault» → elige `~/thw`. Dile exactamente dónde dar click. No configures plugins de Obsidian.

## Paso 3 · Dictado

Pregunta cuál quiere. Una pregunta, dos opciones:

| | Wispr Flow | Handy |
|---|---|---|
| Costo | Plan gratis con límite semanal; después de pago | Gratis, código abierto |
| Dónde corre | En la nube | En tu computadora, sin internet |
| Instalar en Mac | `brew install --cask wispr-flow` | `brew install --cask handy` |
| Instalar en Windows | https://wisprflow.ai | https://handy.computer |

Al terminar, la persona abre la app, da los permisos de micrófono y accesibilidad que pide el sistema y prueba dictando una frase en esta conversación.

## Paso 4 · Linear

1. La persona crea su cuenta gratis en https://linear.app (en el navegador, no aquí).
2. Con «sí», conecta Linear a Claude Code:
   ```
   claude mcp add --transport http --scope user linear https://mcp.linear.app/mcp
   ```
   En la app de Claude también se puede conectar desde la configuración de conectores.
3. La persona abre una conversación nueva, escribe `/mcp` y autoriza Linear en el navegador.
4. Prueba: pide «lista mis proyectos de Linear». Si responde, quedó. Si no, intenta un arreglo; si el segundo intento también falla, ofrece la puerta a ayuda de `ensenanza.md`.

Para qué sirve después: `thw:aterrizar` puede crear los pasos del plan como tareas de Linear, siempre con tu «sí».

## Cierre

Enseña la tabla del Paso 0 actualizada (ya está / falta) y la siguiente acción: `thw:bienvenida` si todavía no tienes perfil; si ya lo tienes, el siguiente paso de `~/thw/progreso.md`.

## Learnings

Al arrancar, lee `~/thw/learnings/setup.md` si existe. Si algo falló o la persona corrigió un paso, con su «sí» añade:

```
## AAAA-MM-DD · título corto
- Qué pasó: qué se pidió y qué salió
- Qué aprendimos: qué funcionó o qué falló
- Qué cambia: qué hacer distinto la próxima vez (una línea)
```

Nunca anota contraseñas, correos ni datos de cuentas.
