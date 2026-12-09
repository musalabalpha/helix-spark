# Plantilla: verificación adversarial (ACH)

Base: Analysis of Competing Hypotheses (Richards Heuer, *Psychology of Intelligence Analysis*, CIA). Se aplica SOLO a los hallazgos que cargan la decisión (2-4 típicamente): los que, de ser falsos, cambiarían la recomendación.

## Prompt refutador (para pase independiente / subagente)

```
Actúa como analista escéptico. Tu trabajo NO es confirmar el siguiente hallazgo — es intentar refutarlo.

<hallazgo>
<afirmación exacta, con su fuente y fecha>
</hallazgo>

<contexto_decision>
<qué decisión carga este hallazgo — 1 línea>
</contexto_decision>

Intenta refutarlo por estas vías, en orden:
1. Fuente contradictoria: busca una fuente independiente que afirme lo contrario o un número distinto.
2. Recencia: busca si hay dato más nuevo que lo deje obsoleto.
3. Sesgo del origen: ¿la fuente original tiene interés en que esto sea cierto (vendor, parte interesada, prensa sin fuente primaria)?
4. Error de lectura: ¿la afirmación generaliza más de lo que la fuente realmente dice (muestra, geografía, periodo, condición)?

<output_format>
**Veredicto:** RESISTE / REFUTADO / CONTRADICCIÓN IRRESOLUBLE
**Evidencia del veredicto:** <1-3 líneas con fuente(s)>
**Corrección propuesta:** <solo si REFUTADO: la versión corregida de la afirmación, o "eliminar">
</output_format>

Si no encuentras nada en contra tras un intento honesto, el veredicto es RESISTE — no inventes objeciones débiles para parecer riguroso.
```

## Reglas de aplicación

- Un pase por hallazgo, independiente (el refutador no ve los otros hallazgos ni la recomendación preliminar).
- RESISTE → entra al reporte con nota de verificación. REFUTADO → corregir o eliminar; si era central, decirlo en el TLDR. CONTRADICCIÓN IRRESOLUBLE → reportar ambas versiones con fuentes; no esconder el empate.
- En alcance "rápida" no hay pase formal: basta contraste básico (2 fuentes independientes para el hallazgo principal).
