---
name: pptx-presentations
description: Úsalo al construir o editar un archivo PowerPoint (.pptx), decks editables para compartir, comités, clientes o trabajo en equipo. Cárgalo después de creating-presentations, cuando ya hay outline.
---

# PPTX Presentations

Prerrequisito: outline y narrativa definidos con `thw:creating-presentations`.

## Herramienta

**pptxgenjs** (Node) con `LAYOUT_16x9` (10" × 5.625"). Genera un script, córrelo y verifica el archivo. Si no está disponible, python-pptx sirve con las mismas reglas. Si tienes instalado el skill `pptx` de Anthropic, úsalo como apoyo.

## Constantes (al inicio del script)

```js
const COLORS = {
  bg: "FFFFFF", primary: "1F4E79",   // default neutro; si tienes marca, su paleta manda
  accent: "2E75B6", body: "2D2D2D",
  muted: "777777", highlight: "FFF2CC",
};
const FONTS = { face: "Segoe UI", title: 26, body: 20, chartLabels: 16, citations: 13 };
// Márgenes 0.5". Una sola fuente en todo el deck.
```

Nunca esparzas colores o tamaños sueltos: todo sale de las constantes. Si tienes marca, sus colores, tipografías y layouts sustituyen estos defaults.

## Coordenadas (consistencia entre slides)

- Título: `y:0.2, w:9.0`, bold, color primary
- Línea divisoria delgada (RECTANGLE): `y:~1.0`
- Cuerpo: desde `y:1.15`
- Pie de cita o fuente: fijo en `y:5.1`, 12–14pt, color muted

## Diseño «sándwich»

- Portada, divisores y conclusiones: fondo primary, texto blanco.
- Contenido: fondo blanco.
- Charlas de más de 15 min: barra de migajas con la sección actual en accent.

## Contenido

- **Cuerpo de 20pt o más, siempre.** Si no cabe, recorta o divide; nunca encojas la letra.
- Evidencia: figura a la izquierda (~5.5"), bullets interpretativos a la derecha (~3.5").
- Charts nativos con `addChart` (editables en PowerPoint): un solo color accent, gridlines tenues, `showValue: true`. No pegues gráficas como imagen si se pueden hacer nativas.
- Tablas nativas, no screenshots.
- Anotaciones sobre charts: ROUNDED_RECTANGLE con relleno claro y borde accent, o highlight amarillo.
- Negritas e itálicas solo para énfasis.
- Fuentes de datos en el pie, consistentes en todo el deck.

## QA después de generar (obligatorio)

1. Extrae el texto del .pptx (markitdown o similar): títulos de acción en todos los slides, ghost deck pasa, máximo 40 palabras por slide.
2. Renderiza a imagen (LibreOffice headless o similar) y revisa: nada encimado, nada cortado, 20pt o más.
3. Checklist final: citas presentes, apéndice etiquetado, cierre en conclusiones.

## Aprendizajes

- **Al arrancar:** si existe `~/thw/aprendizajes/pptx-presentations.md`, léelo y aplícalo.
- **Si hubo una corrección tuya** (preferencia, regla que falló, patrón que funcionó): propón la entrada y, con tu «sí», añádela al mismo archivo:

```
## AAAA-MM-DD · título corto
Qué pasó: …
Qué aprendimos: …
Qué cambia: …
```

- Nunca anotes datos de clientes, nombres, montos, contraseñas ni código.
