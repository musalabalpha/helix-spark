# Plantilla: matriz de alcance (3 niveles)

Presentar SIEMPRE los 3 niveles con costo-tiempo. El usuario elige uno; sin elección no se arranca (excepción: el pedido ya fijó alcance — mapear y decirlo en 1 línea).

## Estructura fija

```md
# Alcance para: <tema>

**Decisión que habilita:** <1 línea, del intake>

## Rápida — <costo-tiempo, ej. ≤5 min>
1 ángulo (web viva) + archivos propios. 2-3 búsquedas, ≤6 fuentes. Sin verificación adversarial formal (solo contraste básico). Sirve cuando la decisión es reversible o de bajo costo.

## Estándar — <costo-tiempo, ej. 15-30 min>
2-3 ángulos (web + académico/técnico + archivos propios). 8-15 fuentes. Verificación adversarial de 2-4 hallazgos clave. El default para decisiones con costo real.

## Profunda — <costo-tiempo, ej. 1-3 h>
Fan-out completo con agentes paralelos, 20+ fuentes, verificación adversarial multi-pase, contradicciones documentadas. Para decisiones caras o difíciles de revertir.

**Mi voto:** <nivel + 1 línea de por qué, marcado como voto no como elección>

¿Cuál corro?
```

## Calibración del costo-tiempo

- Los tiempos de ejemplo son de referencia; ajustar a la herramienta real (paralelo vs secuencial) y decir el número honesto.
- Si el nivel elegido resulta insuficiente a medio camino (la pregunta era más honda), avisar con hallazgos parciales y proponer subir de nivel — no subir en silencio.
