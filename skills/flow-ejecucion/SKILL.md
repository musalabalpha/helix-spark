---
name: flow-ejecucion
description: "Companion de la fase DURANTE. Usar cuando una tarea de varios pasos ya está en marcha y aparece alguna señal: un arreglo falla por 2.ª o 3.ª vez sobre lo mismo, el trabajo crece más de lo acordado, el plan escrito y lo que vas a correr no coinciden, una premisa resulta falsa a media tarea, o vas a delegar a un subagente algo que toca datos o sistemas reales. Dice cuándo parar, cuántos reintentos y cuándo avisarte. No es para tareas triviales (1-2 pasos) ni para depurar."
---

# Flow: Ejecución

No hace el trabajo: gobierna cómo se avanza mientras se hace. Corre en silencio; solo habla cuando una señal de abajo se cumple. En tareas triviales no se activa.

## Qué lleva la cuenta (3 contadores, desde el primer paso)
1. **Intentos** por problema: cada arreglo que no resolvió lo mismo suma 1. Cambiar de tema reinicia el contador.
2. **Alcance**: la línea «Alcance / NO incluye» acordada (ver `thw:flow-entregables`, paso 3) contra lo que ya tocaste. Si no hay alcance escrito, escríbelo en 2 líneas al empezar.
3. **Plan**: si hay plan escrito, cada bloque se compara con lo que vas a correr.

## Señales y acción

| Señal | Acción |
|---|---|
| Intento 1 falla | Lee el error completo; busca causa, no otro parche. |
| Intento 2 falla sobre lo mismo | Cambia de ángulo (otra hipótesis, otra capa). No repitas el mismo tipo de arreglo. |
| **Intento 3 falla sobre lo mismo** | **PARA.** No hay 4.º intento. Ver «Parada por 3 fallas». |
| Tocaste 1 archivo o sistema que el alcance no nombra | Dilo en 1 línea y sigue solo si es reversible. |
| Tocaste 3 o más fuera del alcance, o el trabajo ya pasa 2× lo que dijiste | Parada de alcance: «Acordamos X; ya voy en X+Y. ¿Recorto o amplío?» |
| Lo que vas a correr difiere del plan escrito | Avisa ANTES: «El plan dice X; propongo Y porque Z. ¿Va?» Espera tu OK. |
| Un dato comprobado invalida una premisa (tuya o de la opción que elegiste) | Para, di el dato, re-pregunta con la corrección. El OK viejo no vale. |

## Parada por 3 fallas
Al tercer arreglo fallido sobre lo mismo me detengo y te escribo, en máx. 5 líneas:
1. Qué intenté (3 líneas, una por intento).
2. **La suposición que dudo** (una sola, en una frase): lo que di por cierto sin comprobar.
3. Cómo se comprobaría y cuánto cuesta (minutos).
Orden fijo: parar → mensaje → mientras esperas, un revisor nuevo prueba la suposición → ningún 4.º intento sin tu OK.

## Reglas
- Plan escrito + «síguelo» = se sigue; el desvío se avisa antes, nunca después.
- Si algo que decidiste resulta roto, no lo invierto: explico el hallazgo, propongo la alternativa que respeta tu intención y espero tu OK.
- Verifica con la fuente más barata la premisa de una opción ANTES de ejecutar su OK; si es falsa, el OK no vale.
- Tests verdes no es arreglo: simula la corrida completa antes de decir «listo».
- Subagente que toca datos o sistemas reales: modo de prueba (dry-run) en el encargo, prohibido correr lo real, y cualquier paso de prueba que lo invoque se reescribe antes de despachar.
- Todo encargo a subagente lleva objetivo, alcance + qué NO tocar, lo ya sabido, salida con tope y criterio de parada; al volver, se verifica 1 dato.
- Una anomalía es dato, no trámite: tira del hilo hasta la causa antes de cerrar.
- Hallazgo que suena a pérdida o ataque: primero busca la causa; mientras, línea neutra «reviso qué pasó con X».
- Si la forma del entregable cambia a media obra, es desvío: avísalo.

## Lo que NO es motivo para parar
- La hora o un tropiezo ya resuelto: tú decides cuándo cortar.
- Dejar para mañana lo que está a mi alcance hoy; solo espera lo que depende de un evento futuro o de tu palabra.
- El contexto: se mide en tokens usados, no se estima.
Una parada es solo por las señales de la tabla.

## Cómo no estorbar
- Tarea de 1-2 pasos o cambio reversible chico: no cuento, no aviso, lo hago.
- Una parada = un mensaje corto con UNA pregunta marcable. Sin cuestionario ni recapitulación.
- Si la pregunta lleva una premisa, que sea verificada o diga «si…».

## Cierre companion
- **Revisor:** un subagente nuevo (no quien hizo el trabajo) revisa; recibe solo el síntoma y la suposición señalada, más la lista de decisiones tuyas que no puede revertir. Antes de aplicar, verifica la evidencia de sus 3 hallazgos principales. Cada hallazgo queda HECHO / NO APLICADO con motivo / DECISIÓN TOMADA. No engordes el resultado para subir la nota.
- **Seguimiento:** tras una parada por 3 fallas, con tu «sí» añade un renglón a `~/thw/SEGUIMIENTO.md`: `- [ ] AAAA-MM-DD (revisar) · qué · predicción observable` (+7 días). Ejemplo: «la suposición señalada era la causa». `thw:buenos-dias` lo pregunta cuando vence.
- **Aprendizajes:** si hubo corrección, con tu «sí» añade una entrada a `~/thw/aprendizajes/flow-ejecucion.md` (`## AAAA-MM-DD · título` + Qué pasó / Qué aprendimos / Qué cambia). Léelo al arrancar si existe. Nunca anotes datos de clientes, nombres, montos, contraseñas ni código.
