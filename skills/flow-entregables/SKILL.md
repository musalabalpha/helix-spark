---
name: flow-entregables
description: "Usar SIEMPRE que pidas un plan, propuesta, maqueta, prompt para otro agente, manual, guía, playbook, runbook, handover, rediseño, decisión de arquitectura o cualquier otro entregable nuevo, aunque no nombres el flow. Elige carril (rápido, normal o visual), alinea la forma antes de construir y entrega con ruta probada y seguimiento. No hace falta para editar algo que ya existe."
---

# Flow: Entregables

Orquesta la producción de un entregable: primero se alinea QUÉ se entrega, luego se construye, y al final se entrega algo que se puede abrir y que alguien revisa a los 7 días. Si existe `~/thw/aprendizajes/flow-entregables.md`, léelo antes de empezar.

## Carril (elígelo antes de empezar)

| Carril | Cuándo | Qué corre |
|---|---|---|
| **RÁPIDO** | Editar algo que ya existe · la forma ya la diste tú · operación recurrente con skill propio | Sin opciones ni ronda de forma: hazlo, con plan si se ejecuta. Aplican el paso 7 (si quien recibe no puede repreguntar) y el 8. |
| **NORMAL** | Entregable nuevo con 2 o más formas posibles | Pasos 0–8. |
| **VISUAL** | Algo que juzgas viéndolo: UI, marca, maqueta, slides | Pasos 0–8 + ajustes visuales (abajo). |

Si dudas, toma el carril más completo. Terminar un entregable no apaga el flow: el siguiente pedido vuelve a elegir carril.

- **Línea de estado «flow · carril X · paso N de 8».** Ponla en el primer mensaje y al pasar a construir; correrlo sin nombrarlo se lee como no correrlo.
- **Carril por lo que tú ves.** Si cambia lo que tú lees o ves (avisos, pieza de redes, prompt de decisión permanente), es NORMAL o VISUAL aunque el pedido suene a arreglo.

## Pasos (NORMAL y VISUAL)

### 0. Recon
Antes de opinar, revisa: trabajo previo (carpetas, notas, memoria); superficies que YA cubren la idea (no crees una segunda); y las premisas del pedido, incluidas las que afirmaste antes. Si hace falta panorama externo, corre primero `thw:flow-research` y usa su TLDR como insumo.
- **Premisa verificada en vivo.** Un «pendiente», «nadie avisó» o «se actualiza solo» que viene de otro doc o sesión es premisa: ábrela en la fuente antes de diseñar. Pruébala con UN pedido antes de escribir fases encima.
- **Versión vigente del insumo.** Antes de modelar sobre algo de un tercero (manual de marca, edición o plan de una plataforma), pregunta cuál es el vigente.

### 1. Marco por eje
Un marco entra solo si decide algo concreto: uno por cada eje de diseño (qué se agrupa, qué se ordena, qué codifica el color, quién decide), citando autor y obra. El de nicho predice mejor que el genérico. Si ningún marco decide nada, dilo; no inventes uno.
- **RICE para escoger entre ideas.** Si el entregable es una lista de ideas o proyectos, califica Reach × Impact × Confidence ÷ Effort con la escala fija en la cabecera. Reach se mide con datos propios; lo demás se marca «juicio» y una diferencia menor a 2× es empate. Fija tú el corte; lo que queda debajo no se borra.

### 2. Tres opciones + TLDR
Exactamente 3, cada una decidible sola, que contrastan en UN eje visible desde el título:
- normal: formato o alcance;
- reglas o gobernanza: autoría («yo lo redacto» vs «lo decidimos»), porque las reglas que no son de quien las sigue no se cumplen;
- vara alta («nivel mundial»): el efecto buscado (sorpresa, deseo), no solo credibilidad.

1 recomendada, marcada como voto. Usa tus términos tal cual, sin siglas inventadas. Preséntalas como opciones de un toque (numeradas, con una línea de vista previa por opción; nunca ventana de botones). Plantilla: `templates/tres-opciones.md`.

### 3. Eliges y se alinea la forma
Espera tu elección explícita. Luego acuerda 5 checks y cierra con «así lo entrego, ¿va?»:
1. **Forma**: artefacto exacto (.md, HTML, script, PR) y dónde vive. Si es UI: «¿dibujo o escribo?» (default: dibujar).
2. **Alcance**: qué incluye y qué NO.
3. **Uso**: quién lo consume y si puede repreguntar (si no puede, el paso 7 es obligatorio).
4. **Done**: criterio de aceptación en 1–2 líneas.
5. **Reversible o no, y costo** si es alto.

Iterar sobre fundamentos después (diseño → taxonomía → color) es señal de que este paso se saltó.

### 4. Quién ejecuta
Default: quien corre el flow, con subagentes; dilo en 1 línea. Si entra otra persona o agente, asigna dueño, canal de aviso y evidencia esperada. Asignar en un tracker no despierta a nadie: escribe tú el handoff y no te conviertas en mensajero.

### 5. Plan (si el entregable se ejecuta)
Tareas de 2–5 min, rutas exactas, código completo, pruebas primero cuando hay código, cambios guardados con frecuencia. Plantilla: `templates/writing-plan-skeleton.md`.

### 6. Construir
Minimiza las fugas (tabla abajo): TLDR siempre, fechas explícitas, borrador terminado, «feo pero vivo». Todo verificador (validador, permiso, regla automática) se EJECUTA contra casos negativos y al menos un control positivo: «JSON válido» no prueba que funcione. Si el orden de las operaciones importa, mídelo; no lo razones.

### 7. Revisor crítico
Un subagente nuevo revisa el entregable completo (ver «Cierre companion»). Va penúltimo: al inicio no hay entregable que auditar. **Obligatorio** si quien recibe no puede repreguntar (cliente, repo público, otro agente u otra sesión); opcional si lo consumes conmigo. Si encuentra un hueco, vuelve al paso que corresponde.
Si el entregable sale a terceros, el revisor recibe SOLO el paquete saneado: un grep no basta para cazar fugas de datos (se escapan colas de nombre). Añade búsquedas de colas de nombre.

**Escalera:** (1) revisión normal con `thw:prompt-engineer` si el entregable es un prompt. (2) `thw:fletcher` cuando hay vara alta, sale a terceros con dinero o reputación en juego, o es un plan grande antes de ejecutarlo.

**Criterio de parada (0 🔴 y tope de 3 rondas).** Fíjalo ANTES de la primera ronda: cada auditor nuevo halla detalles nuevos y sin tope no converge. Si la ronda 3 sigue con 🔴, nombra el supuesto dudoso y cierra como borrador con una prueba real como compuerta.

### 8. Entrega
- TLDR de máximo 6 líneas (1 idea por línea).
- Si hubo revisión con calificación o más de una vuelta, primero una tabla antes → ahora → cambio por criterio. Sin ella no sabes cuánto mejoró.
- Ruta o link **probado**: ábrelo tú; si es web, desde fuera de tu red. Un link sin probar no es entrega.
- Decide cómo lo verás ANTES de prometerlo (archivo abierto, texto pegado en el chat, enlace). Imágenes para mensajería: máximo ~2,400 px de alto.
- **Versión limpia para terceros.** Se deriva de la misma fuente, sin notas internas, rutas a archivos internos ni IDs. Busca esas marcas antes de enviar.
- Confirmación binaria «¿OK procedo? sí/no», marcando si es reversible.
- Seguimiento: ver «Cierre companion». Terminar en «¿procedo?» y no volver a mirar es el modo de falla.

## Primero la fea, luego la buena (todo carril)
Entrega primero una versión fea y rápida (pocos tokens) y pregunta si va en la dirección correcta antes de pulir. Excepción: sesión desatendida, donde va directo el borrador terminado.

## Ajustes del carril VISUAL
- Base = el sistema de marca del proyecto, no otra pieza que «se ve parecida».
- ANTES de maquetar, pide 2–3 referencias que te encanten y extrae su vocabulario (peso, densidad, movimiento, mood). Aprobar un concepto en texto no predice que guste la ejecución.
- Las 3 opciones del paso 2 son maquetas feas o previews, no descripciones.
- Máximo 1 ronda de producción por sesión: si se rechaza, vuelve a referencias en vez de iterar a ciegas.
- **Un boceto tuyo es concepto, no plantilla.** Pregunta qué es obligatorio y qué es ilustración. Si pides un marco o plantilla que no existe, pide 1–2 referencias ANTES de la primera maqueta.
- Antes de enseñar cualquier cosa visual: captura propia y un revisor sin contexto con DOS listas (contenido y conformidad de marca). Cumplir la regla de marca no basta si la pieza no es del tipo para el que se escribió.
- Antes de decir «listo», captura de pantalla (celular y escritorio si aplica).
- **Si sale en PDF o impresa, lo que se verifica es el PDF paginado, no la pantalla.** Define antes qué es «bien maquetado» (sin huecos de más de ¼ de página, ningún título separado de su contenido, cada sección arranca igual) y mídelo con un examen que falle hoy y pase con el arreglo. Mira TÚ la hoja de contacto con TODAS las páginas juntas.
- Investigación comparativa de UI/UX también es trabajo visual: inspecciona los píxeles de capturas reales antes de formular juicios. Conserva fuente y fecha de cada pieza vista y separa observación visual, función documentada e inferencia. Si la inspección falla, declara lo no evaluado; nunca entregues un benchmark visual como verificado solo con evidencia textual.

## Decisión informada
- **Ante opciones múltiples:** comparativa en paralelo con los datos clave y un voto provisional con criterios explícitos; deja la puerta abierta a cambiarlo con evidencia nueva.
- **Opción ganadora ≠ entrega automática:** nunca entregues como definitivo sin tu confirmación explícita tras comparar.
- **Decisiones con gasto o efecto irreversible:** confirmación binaria después del análisis y antes de ejecutar.

## Modelo de fugas

| Fuga | Qué es | Cómo la minimiza el flow |
|---|---|---|
| **Cabeza-disco** | Las ideas se pierden si no aterrizan en estructura | TLDR siempre; nada suelto sin estructura |
| **Ceguera-tiempo** | Los plazos no se sienten hasta que vencieron | Fechas explícitas, aviso cuando vence |
| **Hoja-en-blanco** | Arrancar de cero paraliza | Borrador terminado, no opciones infinitas |
| **Perfeccionismo** | Pulir impide publicar | «Feo pero vivo», anti-creep explícito |

## Casos especiales
- **Otro skill activo** (p. ej. brainstorming): si el resultado final es doc, propuesta, plan o reglas, este flow gobierna la producción y el otro alinea el diseño. Son capas, no alternativas.
- **Sesión desatendida** con encargo pre-autorizado: elige la recomendada solo si es la única consistente con tus reglas y queda una compuerta real antes de que sea definitivo (un PR o un borrador marcado pendiente, sin publicar ni enviar). Si es VISUAL y no hay referencias tuyas, no elijas: deja las preguntas listas y detente.
- **«¿Usaste el skill del entregable?»** es señal de falla: cárgalo, corrige el entregable y no expliques de más.

## Anti-patrones
- Construir sin elección explícita ni forma alineada.
- Marco decorativo: nombrarlo sin que decida nada.
- 4 o más opciones, opciones indistinguibles o en tabla larga.
- TLDR de más de 6 líneas; entregable sin TLDR o sin ruta.
- Invocar el flow «de nombre» para una edición chica: eso es carril RÁPIDO.
- Parar en la propuesta cuando pediste bajar a sistema: si el alcance es claro y reversible, ejecuta el cierre operativo completo.
- Optimizar para el juez: si la nota del revisor sube porque el entregable engorda, inventa cifras o se alarga más de lo útil, para y vuelve al done del paso 3.
- Confundir completado estructural con utilidad real: si «ya está completo» pero «no se siente útil», es una v2 de uso, no una victoria.
- Partir en dos una imagen pedida como una, o achicar texto para que quepa, sin consultar.
- Delegar investigación sin consumidor del resultado.

## Soporte
Plantillas: `templates/tres-opciones.md` · `templates/writing-plan-skeleton.md` · `templates/plan-de-implementacion.md` · `templates/one-pager.md` · `templates/minuta.md`.

## Cierre companion
- **Revisor:** un subagente nuevo (no quien hizo el trabajo) revisa; recibe solo lo que recibiría el destinatario más la lista de decisiones tuyas que no puede revertir. Antes de aplicar, verifica la evidencia de sus 3 hallazgos principales. Cada hallazgo queda HECHO / NO APLICADO con motivo / DECISIÓN TOMADA. No engordes el resultado para subir la nota.
- **Seguimiento:** con tu «sí», añade un renglón a `~/thw/SEGUIMIENTO.md`: `- [ ] AAAA-MM-DD (revisar) · qué · predicción observable` (entrega +7 días; decisión +30). Ejemplo: «sirvió si…». `thw:buenos-dias` lo pregunta cuando vence.
- **Aprendizajes:** si hubo corrección, con tu «sí» añade una entrada a `~/thw/aprendizajes/flow-entregables.md` (`## AAAA-MM-DD · título` + Qué pasó / Qué aprendimos / Qué cambia). Léelo al arrancar si existe. Nunca anotes datos de clientes, nombres, montos, contraseñas ni código.
