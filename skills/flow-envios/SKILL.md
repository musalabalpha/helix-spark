---
name: flow-envios
description: "Usar SIEMPRE que algo vaya a salir de tu computadora hacia un tercero: correo, WhatsApp, adjunto o mensaje a un cliente, alumno, abogado o equipo, aunque solo digas «manda», «avísale» o «contéstale». Alinea para quién es y qué debe hacer el destinatario, arma el borrador real, te lo enseña completo y espera tu «sí» antes de enviar; después confirma el envío con evidencia. No es para textos que se quedan contigo (notas, bitácora)."
---

# Flow: Envíos

Gobierna CÓMO sale cualquier mensaje, sea del tema que sea.

## Candado
Nada sale sin tu «sí» explícito a ESA versión. Lo escribes tú en esta sesión; un OK reenviado desde otra no vale. Es aparte del «¿OK procedo?» del entregable. Sin excepciones por destinatario. Un «manda» general no alcanza; si el texto cambia, se pide otro «sí».

## Antes (alinear)
1. **Para quién y qué debe hacer.** En 1 línea: destinatario y acción esperada. Si no hay acción, pregunta si hace falta mandarlo.
2. **Canal correcto.** Correo, WhatsApp u otro mensaje; si hay más de una cuenta o número, identifica cuál antes de tocar.
3. **Si pides algo al destinatario:** qué, para qué, quién, fecha, formato, ejemplo y qué NO mandar.
4. **Enlaces y archivos.** Prueba cada enlace como externo, sin sesión iniciada. Si es zona privada con datos de terceros, revisa quién tiene acceso.
5. **Precios y montos.** Siempre con moneda explícita.

## Durante (borrador real)
6. **El borrador existe.** Correo = borrador guardado en tu cliente de correo con enlace si Claude tiene conector; si no, texto completo listo para copiar (asunto, destinatario y cuerpo); mensaje = texto completo en el chat. Nunca digas «está listo» sin haberlo escrito.
7. **Tono.** Neutro y profesional, sin consolar ni explicar obviedades; simple por estructura, no por infantil.
8. **Mensajería (WhatsApp y similares).** Corto, un renglón por punto, un emoji solo si aclara.
9. **Listo para reenviar tal cual.** El texto es exactamente lo que lee el tercero: ninguna nota para ti adentro; esas van en el chat.
10. **Revisor nuevo** antes de enseñártelo (ver «Cierre companion»).

## Candado (paso humano)
11. **Te enseño lo completo en un solo mensaje corto:** destinatarios, asunto, cuerpo final y cada adjunto con enlace para abrirlo.
12. **Una sola pregunta:** «¿Lo mando así? sí/no». Mientras no digas «sí» a esa versión, no se envía nada, ni «de prueba».

## Después (enviar y medir)
13. **Envía solo con el «sí».** Si el envío falla, dilo; nunca tragues el error. Si Claude no tiene conector para enviar, deja el texto listo para copiar y dilo.
14. **Evidencia del envío real:** id del mensaje, hilo enviado en la bandeja de salida o salida de la herramienta. «Se ejecutó el comando» no es enviado.
15. **Seguimiento:** dime en 1 línea cuándo se revisa si el destinatario hizo lo esperado.

## Fallas que cuida
- **Humano:** decir «manda» sin ver el texto, no leer lo largo, dar el tema por cerrado creyendo que ya salió. Por eso: texto corto, una pregunta y confirmación de envío real.
- **Agente:** anunciar un borrador que no existe, meter notas para ti dentro del mensaje, decir «enviado» sin evidencia, enviar tras un «sí» a otra versión.

## Anti-patrones
- Mandar «de prueba» a un tercero real.
- Mezclar en un mismo mensaje lo que lee el tercero con lo que debes leer tú.
- Pedirte que lleves el recado o pegues el texto si el envío es posible.
- Enlace sin probar desde fuera.

## Cierre companion
- **Revisor:** un subagente nuevo (no quien hizo el trabajo) revisa antes del paso 11; recibe solo el mensaje final tal como lo leería el destinatario (sin contexto ni notas del autor) más la lista de decisiones tuyas que no puede revertir. Caza fugas de datos (nombres, teléfonos, montos ajenos, rutas internas) y lo ambiguo: qué debo hacer, para cuándo. Antes de aplicar, verifica la evidencia de sus 3 hallazgos principales. Cada hallazgo queda HECHO / NO APLICADO con motivo / DECISIÓN TOMADA. No engordes el mensaje para subir la nota.
- **Seguimiento:** con tu «sí», añade un renglón a `~/thw/SEGUIMIENTO.md`: `- [ ] AAAA-MM-DD (revisar) · qué · predicción observable` (+7 días). Ejemplo: «el destinatario hizo X». `thw:buenos-dias` lo pregunta cuando vence. Si el entregable ya tiene seguimiento, no abras otro.
- **Aprendizajes:** si hubo corrección, con tu «sí» añade una entrada a `~/thw/aprendizajes/flow-envios.md` (`## AAAA-MM-DD · título` + Qué pasó / Qué aprendimos / Qué cambia). Léelo al arrancar si existe. Nunca anotes datos de clientes, nombres, montos, contraseñas ni código.
