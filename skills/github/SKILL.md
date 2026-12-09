---
name: github
description: Úsalo para respaldar un proyecto en GitHub o publicar una página en internet con Vercel — «conéctame a GitHub», «respalda mi proyecto», «sube esto a GitHub», «publica la página», «que otros la vean». Guía paso a paso a quien nunca lo ha usado, con tu «sí» antes de subir o publicar. NO es para guardar el cierre del día (eso es thw:wrap-it-up).
---

# github

Son dos cosas distintas:

- **Respaldo:** la carpeta de un proyecto, **privada**, en GitHub (el sitio donde se guarda la copia). Solo la ve quien la creó.
- **Publicación:** solo la carpeta de la página, **pública**, en Vercel (el servicio que la pone en internet).

## Reglas

1. **Un paso por mensaje.** Antes de cada comando di en una frase qué hace.
2. **Nunca pidas ni recibas contraseñas ni códigos de acceso.** La persona entra en el navegador.
3. **Rutas completas** (`/Users/nombre/...`), nunca con `~`.
4. **Nunca uses `--force`** ni borres nada en GitHub o Vercel.
5. Al arrancar, lee `~/thw/aprendizajes/github.md` si existe.
6. **Enseña mientras tanto.** Sigue `ensenanza.md` (carpeta `skills/setup` del plugin thw). Antes, lee `## Aprendido` y `## Ajustes` de `~/thw/progreso.md`. La primera vez que respalde o publique, da la mini-lección «Publicar» y anota su logro. La puerta a ayuda es la del tema «Conectar GitHub», con las reglas de `ensenanza.md`.

## Paso 0 · Qué carpeta

Pregunta qué proyecto quiere respaldar o publicar y confirma la ruta completa. Si la carpeta es `/Users/nombre/thw` entera, avisa que ahí viven su perfil y su bitácora: el respaldo va privado y nada de ahí se publica.

## Conectar

1. Comprueba `git --version` y `gh --version`. `gh` es el programa que habla con GitHub.
2. Si falta alguno, con su «sí»: en Mac `brew install git gh`; en Windows `winget install Git.Git GitHub.cli`. Si no hay Homebrew ni winget: https://git-scm.com y https://cli.github.com. En Windows, al terminar, cierra y abre Claude para que los encuentre, y vuelve a comprobar el paso 1.
3. Si no tiene cuenta, la crea gratis en https://github.com/signup (en el navegador, no aquí).
4. `gh auth status`. Si no hay sesión, dale este comando para correrlo en una terminal: `gh auth login --hostname github.com --git-protocol https --web`. Sale un código de 8 caracteres que se escribe en https://github.com/login/device.
5. `gh auth setup-git`: deja que git use esa sesión.
6. Revisa `git config --global user.name` y `git config --global user.email`. Si falta alguno, con su «sí», uno por mensaje: `git config --global user.name "<su nombre>"`, y después `git config --global user.email "<id>+<usuario>@users.noreply.github.com"` (saca `id` y `usuario` con `gh api user -q '.id'` y `gh api user -q '.login'`). Así su correo real no queda en los cambios.
7. Conectar no respalda nada todavía. Dilo y pregunta: «¿Subo una copia privada de la carpeta?».

## Respaldar (privado)

Todos los comandos se corren dentro de la carpeta del proyecto (`cd "<ruta completa>"` primero).

1. **Revisa antes de subir.** Busca archivos sensibles: `.env*`, `*.key`, `*.pem`, `id_rsa*`, `credentials*`, `.vercel/`, `node_modules/` y hojas con datos de clientes. Ponlos en `.gitignore`. Si la carpeta ya tiene git, mira con `git ls-files` si alguno ya estaba guardado y, con su «sí», sácalo con `git rm --cached <archivo>`; si ya estaba en una versión anterior, avisa que sigue en el historial y no subas sin su decisión. Enséñale qué quedó fuera.
2. Guarda una versión con su «sí»: si no hay git, `git init`; después `git add -A` y `git commit -m "<qué cambió>"`.
3. Si ya existe `origin` (`git remote -v`): antes de subir, `gh repo view --json visibility,url,owner`. Debe ser `PRIVATE` y de su usuario. Si no lo es, para y dile qué encontraste. Si sí, con su «sí», `git push -u origin HEAD`.
4. Si no hay `origin`: con su «sí», `gh repo create <nombre> --private --source . --remote origin --push`. Propón un nombre corto, en minúsculas y con guiones; si ya existe, propón otro.
5. Compruébalo: `gh repo view --json visibility,url`. Debe decir `PRIVATE`. Dale la dirección.

## Publicar (público)

Solo con un «sí» escrito en ese momento. Antes de pedirlo:

1. Pregunta si la página vende algo o es de un negocio, si no lo dijo. El plan gratis de Vercel es solo para uso personal o no comercial. Si es de un negocio, dilo y para: la persona decide si paga o la publica en otro lado.
2. Ubica la carpeta de la página (la que tiene `index.html`) y guarda una versión como en «Respaldar», pasos 1 y 2. `git status --short` no debe mostrar nada de esa carpeta.
3. Revisa la carpeta: sin `[FALTA: …]`, sin datos personales que no se quieran públicos, sin fotos ajenas. Las fotos de celular suelen traer la ubicación (datos EXIF): comprueba que ninguna la traiga y, si la trae, quítala. Si no puedes comprobarlo, dilo antes de pedir el «sí». Enseña la lista de archivos que van a salir.
4. Propón un nombre corto, en minúsculas y con guiones: va a ser la dirección `<nombre>.vercel.app`.
5. Di claro: «Cualquiera en internet va a poder verla, en `<nombre>.vercel.app`. Aunque después la borres, alguien pudo copiarla. ¿La publico?»

Con el «sí» (en Windows escribe `npx.cmd` en lugar de `npx`):

1. `npx -y vercel@68.0.0 whoami`. Si no hay sesión, dale para correr en una terminal: `npx -y vercel@68.0.0 login`, y que entre con **Continue with GitHub**.
2. `npx -y vercel@68.0.0 deploy <carpeta-de-la-página> --prod --yes --project <nombre> --create-if-missing`, con el nombre del paso 4. Manda solo la carpeta de la página; nunca el proyecto entero.
3. Abre la dirección pública **sin sesión** (`curl -I <dirección>`; en Windows `curl.exe -I <dirección>`). Debe responder 200 y verse la página. Si pide entrar a Vercel, esa no es la pública: usa la del proyecto, la más corta que termina en `.vercel.app`. Compruébala antes de decir que quedó.

Para actualizarla, otra vez con su «sí»: guarda, revisa y repite el paso 2.

## Después del primer proyecto: nivel 2

Si `## Ajustes` de `~/thw/progreso.md` no tiene la línea `Nivel 2:`, al terminar su primer respaldo o publicación ofrece en una pregunta: instalar `superpowers` (un plugin que le enseña a Claude a programar con método: planear, probar y revisar antes de dar algo por hecho) / ahora no. Si acepta, instálalo con su «sí» siguiendo el Paso 5 de `thw:setup` (extras) y que abra una conversación nueva. Anota la respuesta en `## Ajustes` (`Nivel 2: superpowers sí|no`); con esa línea, no se vuelve a ofrecer.

## Si falla

Di qué pasó, por qué y un solo arreglo. Tras 3 intentos, para y di qué supuesto dudas. Con el paso detenido (no en medio de un arreglo), puedes ofrecer la puerta a ayuda según `ensenanza.md`; si dice que no, anótalo en `## Ajustes`.

## Aprendizajes

Si la persona corrigió un paso o algo falló, con su «sí» añade a `~/thw/aprendizajes/github.md`:

```
## AAAA-MM-DD · título corto
- Qué pasó: qué se pidió y qué salió
- Qué aprendimos: qué funcionó o qué falló
- Qué cambia: qué hacer distinto la próxima vez (una línea)
```

Nunca anota contraseñas, códigos, usuarios ni direcciones privadas.
