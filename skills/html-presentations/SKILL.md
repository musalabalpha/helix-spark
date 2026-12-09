---
name: html-presentations
description: Úsalo al construir o editar un deck HTML, es decir, presentaciones interactivas en navegador para talleres, pitches en vivo o charlas proyectadas. Cárgalo después de creating-presentations, cuando ya hay outline.
---

# HTML Presentations

Prerrequisito: outline y narrativa definidos con `thw:creating-presentations`.

## Arquitectura (no negociable)

- **Un solo HTML autocontenido.** CSS y JS inline. Sin npm, build ni librerías CDN. Carpeta `assets/` solo para imágenes (rutas relativas, no base64).
- **Escenario fijo 16:9 a 1920×1080.** `.deck-viewport` (llena la ventana) → `.deck-stage` (1920×1080, `transform-origin: 0 0`) → slides apilados en absoluto. El JS calcula `scale = min(w/1920, h/1080)` y centra con `translate(x,y) scale(f)` en cada resize. Sin breakpoints dentro de slides, sin scroll, sin overflow.
- **Cambio de slide:** alterna `.active` con `visibility` + `opacity` + `pointer-events`. NUNCA `display:none`: reglas posteriores como `.slide-content { display:flex }` lo pisan y aparecen todos los slides.
- **Navegación:** flechas, espacio, PgUp/PgDn, swipe, contador `actual/total`. `totalSlides` sale del DOM, no a mano.
- **Tokens:** colores, tipografía y espaciado como variables CSS en `:root` a escala 1920px (`--accent`, `--bg`, `--text-1`, `--title-size: 112px`, `--slide-padding: 72px`). Sin hex crudo fuera de los tokens. Si tienes marca, sus valores sustituyen los defaults.
- **Print:** `@media print` deshace el transform y muestra todos los slides con `break-after: page`. PDF gratis.
- `prefers-reduced-motion: reduce` desactiva animaciones.

## Formato de slide

```html
<div class="slide" data-slide="12">
    <h1>Título de acción</h1>
</div>

<div class="slide section-slide" data-slide="10" data-level="low">
    <p class="section-number">Parte 2</p>
    <h1>Nombre de sección</h1>
    <p class="section-desc">Nivel: Low — descripción.</p>
</div>
```

- `data-slide` secuencial desde 1. Al agregar, quitar o reordenar: renumera TODOS, actualiza los `goToSlide(n)` del índice y verifica que no haya huecos ni duplicados.
- **Journey bar (opcional, para talleres):** barra de avance por niveles (Low/Medium/High/Pro = 25/50/75/100%) bajo la barra de progreso. Los divisores llevan `data-level`; los slides siguientes lo heredan. Oculta en el slide 1. Los badges los inyecta el JS en los `h1`; no los escribas en el HTML.

## Componentes

- Layout: `.two-col` (2 columnas, gap 24px), `.col-card` (+`.good` borde verde, `.bad` borde rojo para antes/después), `.info-grid` + `.info-card`.
- Bloques: `.trigger-box` (concepto clave, gris con borde izquierdo), `.how-to-trigger` («inténtalo», verde), `.warning-box` (naranja), `.code-block` (oscuro, monospace, spans `.comment`/`.key`/`.string`/`.cmd`).
- Listas: `.use-cases` + `.use-case-item` (ícono + texto), `.feature-list`.
- Notas del presentador: SIEMPRE en `<aside class="notes">` (150–300 caracteres por slide), nunca visibles en el slide.

## Diseño

- **Tipografía distintiva:** parejas de Google Fonts o Fontshare. Evita Inter, Roboto, Arial y fuentes de sistema, salvo que tu marca pida otra. Parejas probadas: Fraunces + Work Sans, Cormorant + IBM Plex Sans, Archivo Black + Space Grotesk.
- **Color:** paleta dominante con acentos marcados. Evita el índigo `#6366f1` y el gradiente morado sobre blanco.
- **Fondos con atmósfera:** gradientes radiales en capas, grids sutiles, ruido SVG. No sólidos planos.
- **Motion con presupuesto:** UNA animación de entrada por slide (`.reveal`: opacity 0 + translateY(30px), stagger con transition-delay, easing `cubic-bezier(0.16,1,0.3,1)`). Corporativo: 200–300ms.
- Layouts editoriales: paneles divididos, números de sección grandes. Evita el hero todo centrado y las cuadrículas de cards idénticas.
- Si tienes instalado `impeccable` o `frontend-design`, úsalos para pulir el diseño.

## Workflow

1. **Antes de tocar archivos:** confirma audiencia, duración, idioma y densidad (viene de `creating-presentations`).
2. **Estilo con previews:** genera 3 portadas renderizadas y contrastantes (segura, atrevida, comodín) con contenido real, nunca «Opción A». Tú eliges viendo.
3. **Construye** el sistema elegido en todos los slides.
4. **Verifica visualmente:** recorre todos los slides en el navegador y toma screenshots (1280×720) si tienes una herramienta de navegador (por ejemplo playwright); si no, pide a la persona que la abra y revise cada slide. Un check de `scrollHeight` no detecta paneles encimados. Repite tras CADA cambio. Si un slide desborda, divídelo.
5. **Entrega:** abre en el navegador, explica la navegación (flechas, espacio) y ofrece PDF vía print.

## Aprendizajes

- **Al arrancar:** si existe `~/thw/aprendizajes/html-presentations.md`, léelo y aplícalo.
- **Si hubo una corrección tuya** (preferencia, regla que falló, patrón que funcionó): propón la entrada y, con tu «sí», añádela al mismo archivo:

```
## AAAA-MM-DD · título corto
Qué pasó: …
Qué aprendimos: …
Qué cambia: …
```

- Nunca anotes datos de clientes, nombres, montos, contraseñas ni código.
