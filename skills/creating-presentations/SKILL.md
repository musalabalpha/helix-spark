---
name: creating-presentations
description: Úsalo al crear cualquier presentación, deck, pitch, material de taller o al convertir un documento en slides, antes de escribir contenido o código. Cubre estructura narrativa, densidad y elección de formato (PPTX o HTML). Frase para llamarlo: «hazme una presentación».
---

# Creating Presentations

Skill maestro. Léelo antes de construir slides; después carga el del formato: `thw:pptx-presentations` o `thw:html-presentations`.

## Antes de diseñar

Si tienes una marca (paleta, tipografías, voz), úsala: manda sobre los defaults de los skills de formato. Si no, usa los defaults.

## Elección de formato

| Situación | Formato | Skill |
|---|---|---|
| Se comparte o otros lo editarán | PPTX | `pptx-presentations` |
| Se presenta en pantalla (taller, pitch en vivo) | HTML | `html-presentations` |
| Ambas | HTML para impartir + PPTX/PDF para compartir | ambos |

Si no es obvio, pregunta: «¿lo vas a proyectar tú, o lo vas a mandar para que otros lo lean o editen?»

Si tienes instalado el skill `pptx` de Anthropic, úsalo como apoyo para el archivo.

## Estructura narrativa (todo formato)

1. **Outline slide por slide primero**, validado contigo.
2. **Títulos de acción, no etiquetas.** Oración completa con el mensaje («La cartera vencida bajó 12% tras la política nueva», no «Resultados»). Máximo 2 líneas.
3. **Prueba del ghost deck:** lee solo los títulos en secuencia; deben contar el argumento. Si no, corrígelos antes de construir.
4. **Un trabajo por slide.** Si hace dos cosas, divídela.
5. **Espina narrativa** (una, consistente):
   - **Answer-first:** conclusión primero, luego soporte. Default para comités y gente con prisa.
   - **SCR:** Situación, Complicación, Resolución. Propuestas y ventas.
   - **Embudo:** contexto, hueco, enfoque, hallazgos. Talleres y temas nuevos.
6. **La pregunta o afirmación central va explícita** en el slide 2 o 3, sola.
7. **Cierra con conclusiones** (2–4 takeaways + siguiente paso), que se queden en pantalla durante preguntas. Nunca «Gracias» a secas.
8. **Apéndice:** pre-construye slides para las 3–5 preguntas más probables.
9. **Ritmo:** máximo 1 slide por minuto.

## Densidad (pregunta antes de construir)

- **En vivo:** 1 idea por slide, 1–3 bullets, letra grande.
- **Para leer solo (PDF o correo):** slides autosuficientes, 4–8 bullets, tablas.
- Si no cabe, divide en más slides. Nunca encojas el texto.

## Texto y exhibits

- Máximo 40 palabras de cuerpo por slide; 3–5 bullets de una idea; redacción telegráfica.
- Un solo chart, tabla o diagrama por slide, que respalde el título.
- Anota el hallazgo clave sobre la gráfica (flecha, sombreado, «↑ 23% vs. meta»).
- Gráficas para tendencias y comparaciones; tablas solo si importan los valores exactos.
- **Nunca inventes cifras.** Si falta un número, márcalo `[DATO PENDIENTE]`.

## Checklist antes de entregar

- [ ] Ghost deck pasa
- [ ] Densidad acorde al uso (vivo o lectura)
- [ ] Marca aplicada, si hay
- [ ] Exhibits anotados, sin gráficas huérfanas
- [ ] Sin datos inventados; pendientes marcados
- [ ] Cierre con conclusiones + siguiente paso
- [ ] Verificado visualmente (render o screenshot), no solo el código

## Aprendizajes

- **Al arrancar:** si existe `~/thw/aprendizajes/creating-presentations.md`, léelo y aplícalo.
- **Si hubo una corrección tuya** (preferencia, regla que falló, patrón que funcionó): propón la entrada y, con tu «sí», añádela al mismo archivo:

```
## AAAA-MM-DD · título corto
Qué pasó: …
Qué aprendimos: …
Qué cambia: …
```

- Nunca anotes datos de clientes, nombres, montos, contraseñas ni código.
