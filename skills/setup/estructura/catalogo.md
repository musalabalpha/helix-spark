# Catálogo de piezas

Cada pieza de The Helix Way en una ficha con los mismos 5 campos. Lo lee Claude; la versión para ver está en `catalogo.html`. Si cambias una ficha aquí, cámbiala también allá.

Orden del trabajo: área → iniciativa → proyecto → tarea.

## Tu trabajo

### Área
- **Qué es:** lo que cuidas siempre, en tu vida o tu trabajo.
- **Cuánto dura:** no termina.
- **Vive en:** `ontologia.md` y `areas/<área>/`.
- **Se conecta con:** tiene iniciativas.
- **Ejemplo:** Clientes. Salud.

### Iniciativa
- **Qué es:** una meta con número y fecha: de cuánto a cuánto, para cuándo.
- **Cuánto dura:** meses, hasta su fecha.
- **Vive en:** `ontologia.md`.
- **Se conecta con:** cuelga de un área; la trabajan uno o más proyectos.
- **Ejemplo:** Subir clientes activos de 20 a 30 para junio.

### Proyecto
- **Qué es:** trabajo con inicio, fin y un dueño.
- **Cuánto dura:** semanas.
- **Vive en:** `proyectos/<nombre>/proyecto.md`.
- **Se conecta con:** sirve a una iniciativa; tiene tareas y entregables.
- **Ejemplo:** Reporte semanal automático.

### Tarea
- **Qué es:** algo que se puede hacer ya.
- **Cuánto dura:** un día o menos.
- **Vive en:** `tablero.md`, o en tu gestor si usas uno.
- **Se conecta con:** es parte de un proyecto; si no tiene, va a `inbox/`.
- **Ejemplo:** Mandar el reporte del lunes.

### Entregable
- **Qué es:** lo que un proyecto produce y se puede ver.
- **Cuánto dura:** se queda; cuando ya no sirve, va a `archivo/`.
- **Vive en:** `proyectos/<nombre>/entregables/`.
- **Se conecta con:** cierra un proyecto; casi siempre lo hace un skill.
- **Ejemplo:** El reporte de la semana en PDF.

### Recurso
- **Qué es:** algo de otra persona, o que sirve en más de un proyecto.
- **Cuánto dura:** mientras siga vigente.
- **Vive en:** `biblioteca/<tipo>/`, con su fila en `biblioteca/indice.md`.
- **Se conecta con:** lo usan varios proyectos; se guarda en la biblioteca.
- **Ejemplo:** Tu plantilla de cotización.

## Tu carpeta

### Memoria
- **Qué es:** lo que la IA sabe de ti al empezar. Máximo 30 líneas, cada una con fecha.
- **Cuánto dura:** cada línea, hasta que deja de ser cierta; entonces pasa a `memoria-archivo.md`.
- **Vive en:** `memoria.md`; el detalle por tema, en `memoria/`.
- **Se conecta con:** Claude la lee al abrir cada conversación.
- **Ejemplo:** «Prefiero respuestas cortas, con opciones».

### Bitácora
- **Qué es:** lo que pasó y por qué.
- **Cuánto dura:** solo crece; nada se borra.
- **Vive en:** `bitacora/` y `proyectos/<nombre>/bitacora.md`.
- **Se conecta con:** una entrada por sesión y una por semana.
- **Ejemplo:** «18-dic: armé el reporte; falta el dato de ventas».

### Biblioteca
- **Qué es:** donde guardas tus recursos, en 7 tipos.
- **Cuánto dura:** no termina.
- **Vive en:** `biblioteca/`, con su lista en `indice.md`.
- **Se conecta con:** guarda recursos; Claude la busca antes de pedirte algo.
- **Ejemplo:** `biblioteca/lecturas/the-helix-way.html`.

### Receta
- **Qué es:** un pedido que guardaste con nombre para repetirlo igual.
- **Cuánto dura:** mientras lo uses.
- **Vive en:** `pedidos/`.
- **Se conecta con:** Claude la sigue cuando la nombras.
- **Ejemplo:** «Hazme el reporte de la semana».

### Skill
- **Qué es:** una receta que Claude sigue igual cada vez, con sus pasos y reglas.
- **Cuánto dura:** se queda y mejora con tus correcciones.
- **Vive en:** el plugin; lo que aprende de ti, en `aprendizajes/`.
- **Se conecta con:** produce entregables.
- **Ejemplo:** «Hazme una presentación».

### Nivel
- **Qué es:** qué tanto hace la IA por ti: Responde → Recuerda → Actúa.
- **Cuánto dura:** subes cuando ya cumples lo del nivel.
- **Vive en:** `registro.md`.
- **Se conecta con:** cambia lo que Claude te ofrece.
- **Ejemplo:** Recuerda: Claude ya lee tu carpeta al empezar.
