---
name: flow-research
description: "Investigación para decidir algo: «investiga a fondo», «necesito saber X antes de decidir Y», «compárame opciones», «dame el panorama de…». Arranca por la decisión que habilita, ofrece 3 niveles de alcance con costo y tiempo, busca en varias fuentes, intenta refutar los hallazgos clave y entrega TLDR + hallazgos accionables + decisión + fuentes. No es para preguntas factuales sueltas ni para leer una URL."
---

# Flow: Research para decisiones

Úsalo cuando la investigación alimenta una decisión concreta y amerita más de una búsqueda rápida. NO para: preguntas factuales sueltas, leer una URL, reportes recurrentes con formato fijo. Si existe `~/thw/aprendizajes/flow-research.md`, léelo antes de empezar.

## Cuándo aplica
- Pides «investiga a fondo», «necesito saber X antes de decidir Y», «compárame opciones de Z».
- La respuesta combina más de un tipo de fuente (web, académico, tus archivos).
- Un hallazgo equivocado cuesta de verdad: una compra, una estrategia, un diseño, una postura.

Si es una pregunta rápida, contesta directo sin este flow. Si pides rigor académico con citas y reporte largo, usa una herramienta de investigación académica.

## Marco
- **Ciclo de Inteligencia** (Mark Lowenthal, *Intelligence: From Secrets to Policy*): inteligencia que no responde a una decisión de quien la consume es ruido. Por eso el paso 1 arranca por la decisión, no por el tema.
- **Analysis of Competing Hypotheses** (Richards Heuer, *Psychology of Intelligence Analysis*): no busques evidencia que confirme el hallazgo; intenta refutarlo. Sobrevive el que resiste. Es la columna del paso 4.

Si en una corrida el marco no cambia ninguna conclusión, dilo y omítelo.

## Pasos

### 1. Intake: la decisión primero
Antes de buscar, fija **qué decisión habilita**. Plantilla: `templates/intake-decision.md`.
- Si el pedido ya la trae, no re-preguntes: refléjala en 1 línea y sigue.
- Si no, UNA pregunta: «¿qué vas a decidir con esto?».
- Si no hay decisión (curiosidad), este flow no aplica: contesta directo.

La decisión define qué es «hallazgo clave» (paso 4) y qué es ruido.

### 2. Alcance en 3 opciones
Presenta 3 niveles con costo y tiempo: **rápida / estándar / profunda**. Plantilla: `templates/matriz-alcance.md`.
- Tú eliges UNA. No infieras la elección ni arranques sin confirmación.
- Excepción: si el pedido ya fijó el alcance («rápido», «no más de 10 min»), mapéalo al nivel y dilo en 1 línea.

### 3. Búsqueda en varias fuentes
Recolecta desde ángulos distintos, no sinónimos de la misma búsqueda:
- **Web**: noticias, documentación, foros, comparativas (búsqueda web normal).
- **Académico o técnico**: papers, estándares, fuentes primarias.
- **Tus archivos**: notas, carpetas, investigación previa (evita re-investigar; es el más barato, va primero).

Cada ángulo corre ciego a los demás; la síntesis cruza después. El nivel de alcance fija cuántos ángulos y fuentes.

**Cero costos ocultos.** Usa búsqueda web normal y tus archivos. Si una herramienta cuesta dinero o créditos, avisa cuánto y espera tu «sí» antes de usarla.

Registra fuente + fecha de cada hallazgo desde el primer momento: reconstruir citas al final es la fuga clásica. Guarda el original de cada fuente que cites (texto completo, no un extracto) en una carpeta de la investigación, con una lista `{url, archivo}`. Sin original no hay cómo comprobar la cita.

### 4. Verificación adversarial
No se verifica todo: solo los hallazgos que **cargan la decisión** (los que, de ser falsos, cambiarían la recomendación). Típicamente 2-4.

Para cada uno, un pase independiente que intenta **refutarlo**: fuente contradictoria, dato más reciente, sesgo del origen, error de lectura. Prompt listo: `templates/verificacion-adversarial.md`.
- Resiste → entra al reporte con su evidencia.
- Refutado → se corrige o se elimina; si era central, dilo en el TLDR.
- Contradicción irresoluble → se reporta con ambas fuentes. No escondas el empate.

**Citas.** Antes de decir «citas verificadas», cada cita se compara contra el original guardado, no contra un resumen hecho con esas mismas citas. Una cita sin original o sin respaldo se reporta tal cual.

### 5. Salida
Formato fijo (`templates/salida-research.md`):
1. **TLDR**: 4-6 líneas escaneables que respondan la pregunta.
2. **3 hallazgos accionables** como máximo, cada uno con su evidencia y estado de verificación.
3. **La decisión que habilita**: 1-2 líneas.
4. **Fuentes**: numeradas, con qué aportó cada una.

Borrador terminado, no menú de lecturas pendientes. Si la evidencia es débil o parcial, dilo en el TLDR; no inventes certeza. En el chat, máximo 5 líneas y 1 decisión; el reporte completo vive en un archivo con ruta abierta y probada.

## Anti-patrones
- Buscar sin haber fijado la decisión. Tema sin decisión = research sin fondo.
- Inferir el alcance en vez de ofrecer las 3 opciones.
- Fan-out de sinónimos: 3 búsquedas que son la misma no son 3 ángulos.
- Verificar todo (parálisis) o nada (credulidad).
- Llamar «verificada» a una cita cotejada contra su propio anexo: verde circular.
- Confirmar el hallazgo en vez de refutarlo: el pase que «busca apoyo adicional» no es adversarial.
- Más de 3 hallazgos en la salida. El cuarto va a un anexo o no va.
- Un reporte que resume fuentes en vez de responder la pregunta.
- Re-investigar lo que ya investigaste: tus archivos van primero.
- **Iniciar con un seguimiento pendiente activo.** Antes del paso 3, busca en tus notas compras, monitoreos o pedidos abiertos sobre el tema; si existe, recupera su estado actual en vez de buscar desde cero.
- **Volumen exterior ≠ capacidad útil.** Dimensiones en litros solo como referencia; la capacidad real depende de bolsillos, paredes y forma.

## Soporte
Plantillas: `templates/intake-decision.md` · `templates/matriz-alcance.md` · `templates/verificacion-adversarial.md` · `templates/salida-research.md`.

## Cierre companion
- **Revisor:** el paso 4 ya es un revisor independiente. Además, un subagente nuevo (no quien hizo la investigación) revisa el reporte; recibe solo lo que recibirías tú más la lista de decisiones tuyas que no puede revertir. Antes de aplicar, verifica la evidencia de sus 3 hallazgos principales. Cada hallazgo queda HECHO / NO APLICADO con motivo / DECISIÓN TOMADA. No engordes el reporte para subir la nota.
- **Seguimiento:** con tu «sí», añade un renglón a `~/thw/SEGUIMIENTO.md`: `- [ ] AAAA-MM-DD (revisar) · qué · predicción observable` (entrega +7 días; decisión +30). Ejemplo: «la decisión X se tomó usando este reporte». `thw:buenos-dias` lo pregunta cuando vence.
- **Aprendizajes:** si hubo corrección, con tu «sí» añade una entrada a `~/thw/aprendizajes/flow-research.md` (`## AAAA-MM-DD · título` + Qué pasó / Qué aprendimos / Qué cambia). Léelo al arrancar si existe. Nunca anotes datos de clientes, nombres, montos, contraseñas ni código.
