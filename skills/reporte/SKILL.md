---
name: reporte
description: Úsalo cuando la persona quiere mandar lo que aprendió usando thw, sin datos privados — «manda mi reporte», «quiero mandar mis comentarios», «cómo le aviso qué falló». Arma un reporte con campos fijos a partir de ~/thw/aprendizajes y ~/thw/progreso.md, se lo enseña completo y, con su «sí», le deja el texto listo para copiar. No manda nada por su cuenta. Frase para llamarlo: «manda mi reporte».
---

# reporte

## Qué es

Un reporte corto para mejorar thw. Sale solo lo que dice **cómo funcionó thw**, nunca **en qué trabajó la persona**. Nada se envía solo: la persona lo copia y lo manda si quiere.

## Pasos

1. **Lee** solo esto, si existe: los archivos de `~/thw/aprendizajes/` y las casillas de `~/thw/progreso.md`. No leas el perfil, las notas, los planes ni las conversaciones.
2. **Convierte** cada nota en una fila con estos campos y nada más:

   | Campo | Qué va | Ejemplo |
   |---|---|---|
   | Fecha | AAAA-MM-DD | 2026-12-09 |
   | Skill | el nombre del archivo de la nota | bienvenida |
   | Qué pasó | una de: se perdió · error · corrigió · se aburrió · funcionó | se perdió |
   | Dónde | el paso o parada del skill, en palabras de thw | parada 3, reglas |
   | Detalle | qué hizo o dijo thw que no sirvió, en máximo 15 palabras | «la pregunta de áreas tenía palabras técnicas» |
   | Error | el texto exacto de un error del sistema, si hubo | `command not found: claude` |

3. **Limpia** antes de enseñar: en «Detalle» describe a thw, no la tarea («pedí un correo a mi cliente X» → «tarea de escribir»). En «Error», cambia `/Users/<nombre>` por `~`. Quita nombres de personas o empresas, montos, correos, teléfonos, direcciones, rutas de sus archivos y cualquier contenido de su trabajo. Si una fila no se puede contar sin eso, déjala fuera.
4. **Agrega arriba 3 líneas:** app (Claude Code o Codex) · sistema (Mac o Windows) · avance (cuántas casillas marcadas de cuántas en `progreso.md`, sin el texto de cada casilla).
5. **Enséñale el reporte completo** en un bloque de código y pregunta, con opciones numeradas:
   1. Está bien, déjamelo listo para copiar
   2. Quita una fila (dime cuál)
   3. No lo mandes
6. Con «1», dile: «Cópialo y mándaselo a quien te compartió thw, por WhatsApp o correo». No lo envíes tú, no lo subas a ningún lado y no lo guardes en otro archivo.

Si no hay notas ni `progreso.md`, dilo en una línea y ofrece contestar 3 preguntas fijas (dónde te atoraste, qué no entendiste, qué volverías a usar) con el mismo formato y la misma limpieza.
