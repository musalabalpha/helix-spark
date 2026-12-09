---
name: fletcher
description: "Usar cuando quieras subir de nivel un entregable tangible con un tribunal de expertos exigentes: «fletcher», «método Fletcher», «auditoría Fletcher», «pásale un Fletcher», «tribunal», «otra ronda», «quiero que quede de primer nivel». Antes de auditar, propone los perfiles y espera tu autorización. Luego un agente nuevo audita en solo lectura y entrega una hoja de calificaciones con plan; se arregla por bloques y se re-audita con otro agente nuevo. No es para revisar un diff o PR, ni para pulir un método abstracto sin caso real."
---

# Fletcher

Un tribunal audita con un prompt fijo, el hilo principal arregla por bloques y otro agente nuevo vuelve a calificar. Se repite hasta llegar a la meta o hasta que la ronda deje de valer.

**Dilo en voz alta.** En el primer mensaje y al cambiar de paso, una línea: «Fletcher · R<N> · paso <N> de 7». Correr el skill sin nombrarlo se lee como no correrlo.

## Paso 1. Alinear qué se audita
Si el entregable salió de `thw:flow-entregables`, su paso 3 ya acordó forma, alcance, uso y done: tómalos de ahí. Si no, reúne (buscando primero en tus archivos):
- Qué se audita y para qué lector.
- Qué significa «terminado» en este caso.
- Si tú ya aprobaste el entregable para pasar a Fletcher.
- **«Al nivel de X» o «lo mismo que con X»:** se audita el producto final (lo que ve el lector), no el plan ni el prompt; la R1 abre con la brecha medida contra X. Copia la receta que funcionó con X; no inventes otro proceso.
- **El entregable ya está completo en datos.** Fletcher pule; no sustituye datos que faltan. Si faltan, primero datos y luego R1.

Si quieres mejorar otra cosa que el entregable nombrado, acláralo aquí. Sobre un método abstracto el loop optimiza para el juez.

## Paso 2. Autorizar los perfiles (candado)
**No se lanza ningún agente sin que tú autorices los perfiles.** Aplica en cada uso nuevo, aunque exista una ronda parecida.

1. Propón de 4 a 5 perfiles. Por cada uno: nombre, qué pregunta responde, marco que usa y por qué entra.
2. Pídelos en una sola pregunta: aprobar, quitar, cambiar o agregar.
3. Espera tu OK explícito. Sin él, no se audita.
4. Anota los perfiles autorizados en `PROMPT.md`.

Las rondas siguientes reutilizan los perfiles. Quitar, cambiar o agregar uno pide autorización otra vez.

**Un perfil por eje de decisión** (qué se agrupa, qué se ordena, quién decide, qué cuesta). Un marco entra solo si decide algo de ese eje, citando autor y obra; el de nicho predice mejor que el genérico. Un marco sin obra real se declara como juicio; no se inventan autores ni estudios.

**Lector frío.** Si el entregable sale a terceros, uno de los perfiles es un lector sin contexto cuyo ÚNICO insumo es el paquete saneado: sin candados, sin historia y sin notas del autor. Caza lo que el resto ya no ve, incluidas las fugas de datos.

## Paso 3. Candados y premisas
- **Candados:** decisiones tuyas que ningún revisor puede exigir revertir. Se escriben antes de la R1. Si un hallazgo choca con una, va como pregunta a ti citando la decisión.
- **Premisas:** cada hecho que el prompt afirme se comprueba contra registros, no contra memoria.
- **Ya sabido:** lo que no cuenta como hallazgo nuevo.

## Paso 4. Lanzar el tribunal
Subagente nuevo, en segundo plano, solo lectura. Nunca el mismo que arregló. Carpeta de trabajo, junto al entregable que se audita (no en `~/thw`): `auditorias/AAAA-MM-DD-fletcher-<tema>-rN/` con `calificaciones.md` y `PROMPT.md`. Plantilla:

```
Actúa como un tribunal de <N> maestros que revisan a su alumno favorito: <entregable>. Cada uno tiene más de 20 años en su oficio y el temperamento de Terence Fletcher: exigente, seco, convencido de que el alumno puede llegar a la élite. Criterio de éxito: <lector> lee la hoja en 3 minutos y sabe qué corregir primero, por qué y cuánto cuesta.

<context>
Qué es, para quién, archivo exacto, cómo verlo, qué no tocar y un hecho real de uso. Candados. Ya sabido. Rondas previas: calificaciones; calificar desde cero.
</context>

<marco_teorico>
Perfiles autorizados, con su marco y justificación. Cada hallazgo debe cambiar una decisión; si no cambia nada, no va.
</marco_teorico>

<constraints>
- Tono Fletcher dirigido al trabajo: frases cortas, sin insultos. Cada crítica termina en lo que exige.
- Evidencia obligatoria: captura, archivo:línea o comando con salida real. Sin evidencia, no existe. No inventar estudios ni cifras.
- Lo que ya es élite se reconoce en una línea.
- SOLO LECTURA fuera de la carpeta de la ronda: no editar, no correr scripts con efectos, no enviar mensajes ni escribir en servicios externos.
</constraints>

<output_format>
`calificaciones.md`, máximo 5 elementos por bloque:
1. Veredicto en 1 línea, promedio y una tarjeta por maestro: 0-100 (90+ élite, 70-89 profesional, <70 no sale), cambio contra la ronda previa y veredicto de 1 línea.
2. Lo que exijo corregir primero: máximo 5 por maestro, con evidencia, severidad 0-4 y exigencia.
3. Plan TOP 10 en orden de ataque: impacto, horas, quién lo pide y si necesita OK del dueño.
4. Preguntas para el dueño: máximo 5, opción múltiple.
5. Al final: hallazgos restantes y qué no se pudo revisar.
Respuesta final de máximo 20 líneas: ruta, calificaciones, top 3 y qué no se pudo revisar. Parar; no corregir nada.
</output_format>

Antes de escribir: ¿qué hallazgos se repiten entre maestros? ¿Cuál hace más daño al lector real? ¿Qué ya está a nivel élite?
```

## Paso 5. Verificar al auditor y entregar
- Reproduce las cifras y la evidencia del top 3 antes de actuar.
- Abre el entregable y revisa tú una captura o el archivo real antes de decir que quedó.
- **Entregable visual:** el tribunal lo evalúa con capturas reales (celular y escritorio), no leyendo el código. Si sale en PDF o impreso, la evidencia es el PDF paginado. Si una captura falla, la ronda declara qué quedó sin ver.
- **Cada ronda cierra con una tabla en el chat:** una fila por maestro con su nota anterior, la de esta ronda, el cambio y un resumen de una línea; al final, el promedio. Va antes de cualquier otra cosa del mensaje.

## Paso 6. Arreglar por bloques
Solo con el alcance que hayas pedido. Lo que toque dinero, publicación o decisiones tuyas se te pregunta.
- Antes del primer bloque, guarda una copia congelada de lo auditado en la carpeta de la ronda (`anterior/`).
- Bloques por tema y severidad, con los candados como B0.
- Un cambio guardado por maestro y verificación real del entregable.
- Bitácora con tres etiquetas: `HECHO`, `NO APLICADO` con motivo, `[DECISIÓN TOMADA]`.
- Si dos cifras no cuadran por venir de bases distintas, se concilian a la vista; no se ajusta una para que cuadre.

## Paso 7. Re-auditar o cerrar
Agente nuevo, mismos perfiles, carpeta `-rN+1`. Cada ronda dice qué quedó sin probar.

**Versión contra versión (desde R2).** Antes de re-auditar, comprueba que el arreglo mejoró el entregable. Los 5 votantes son agentes: van en la misma pregunta del paso 2.
1. Prepara el par: la copia congelada y la versión arreglada, como A y B, sin fechas, autor, notas ni metadatos que digan cuál es nueva. Sortea qué es A para cada votante y guarda la clave en `CLAVE.json`, fuera de los paquetes; con 5 votantes, la nueva es A en 2 o 3.
2. Lanza 5 agentes nuevos, en paralelo y solo lectura. Reciben lector, tarea y candados; no reciben «Ya sabido», notas, rondas ni bitácora. Cada uno elige A o B (sin empate), da su evidencia y dice qué empeoró en la ganadora.
3. La nueva gana con 4 de 5 votos o más. Con menos, pausa la re-auditoría: di qué señalaron los votos en contra y pregunta si se corrige o se regresa. El agente nunca regresa la versión por su cuenta.
4. Lo que empeoró se corrige solo dentro del alcance autorizado. La tabla de la ronda siguiente lleva debajo: «Nueva contra anterior: N de 5». Los votos no sustituyen las notas ni el piso 85.

**Piso 85.** Con promedio bajo 85 no se propone cerrar, aunque la ganancia sea chica: se busca qué bloquea y se arregla. Desde 85, propón cerrar cuando pase una de estas:
- Cada maestro llegó a 90.
- La ganancia por ronda baja de 2 puntos y lo pendiente ya no bloquea.
- Lo que falta solo se cierra con casos reales.

Tú decides el cierre, siempre: nunca con `[DECISIÓN TOMADA]`, tampoco en un loop nocturno. Si fijaste una meta («hasta 90»), no se para antes sin tu OK. Cerrar por cuenta del agente deja las notas a medias. Si la calificación sube porque el entregable engorda o inventa cifras, para: se está optimizando para el juez.

## Cierre companion
- **Revisor:** un subagente nuevo (no quien hizo el trabajo) revisa; recibe solo lo que recibiría el destinatario más la lista de decisiones tuyas que no puede revertir. Antes de aplicar, verifica la evidencia de sus 3 hallazgos principales. Cada hallazgo queda HECHO / NO APLICADO con motivo / DECISIÓN TOMADA. No engordes el resultado para subir la nota.
- **Seguimiento:** al cerrar el loop, con tu «sí» añade un renglón a `~/thw/SEGUIMIENTO.md`: `- [ ] AAAA-MM-DD (revisar) · qué · predicción observable` (entrega +7 días). Ejemplo de predicción: «sirvió si se aplicó el TOP 10 hasta el punto N». `thw:buenos-dias` lo pregunta cuando vence.
- **Aprendizajes:** si hubo corrección, con tu «sí» añade una entrada a `~/thw/aprendizajes/fletcher.md` (`## AAAA-MM-DD · título` + Qué pasó / Qué aprendimos / Qué cambia). Léelo al arrancar si existe. Nunca anotes datos de clientes, nombres, montos, contraseñas ni código.
