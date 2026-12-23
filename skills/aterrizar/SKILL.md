---
name: aterrizar
description: Úsalo cuando ya decidiste algo y necesitas convertirlo en pasos con responsable y fecha. También cuando una decisión lleva semanas aprobada y no la has ejecutado, cuando un proyecto arrancó y no sabes cuál es el siguiente paso, o cuando te preguntan "¿en qué va?" y no sabes contestar. Frase para llamarlo: «aterriza esto».
---

# aterrizar

## Qué es

Convierte una decisión ya aprobada en una secuencia que puedes ejecutar tú, o alguien a quien se la delegas, sin volver a preguntar.

**Principio:** una decisión sin plan es una intención. El plan es lo que la vuelve trabajo.

## Cuándo usarlo

- Dijiste "sí" a algo y no ha pasado nada en tres semanas.
- Un proyecto arrancó y cada paso se entiende distinto cada vez que lo retomas.
- Te preguntan cómo vas y no sabes.
- Vas a delegar algo (proveedor, asistente, pareja) y quieres que se ejecute sin ti encima.

**Cuándo NO:** todavía no decides → usa `decidir`. Aterrizar algo no decidido produce planes que se tiran.

## La frontera

**Propuesta = antes del "sí". Plan = después del "sí".**

Si estás escribiendo un plan y todavía dice "podríamos hacer A o B", no es un plan. Regresa a `decidir`.

Un plan tiene una sola ruta: la que escogiste.

## Qué produce — el plan

| Parte | Qué contiene | Por qué |
|---|---|---|
| **Alcance** | Qué sí incluye | Define contra qué se mide |
| **Fuera de alcance** | Qué NO incluye, explícito | Es lo que evita que crezca solo |
| **Pasos** | En orden, con lo que hay que hacer | Ejecutable sin interpretarte |
| **Responsable** | Una persona por paso: casi siempre tú; si delegas, esa persona | Dos responsables = cero responsables |
| **Fecha** | Para cada paso, la fecha en que arranca y la fecha en que termina | Sin fecha, el paso espera para siempre |
| **Insumos** | Qué se necesita para arrancar cada paso | Un paso sin su insumo no arranca |
| **Dependencias** | Qué tiene que estar listo antes | Descubre el orden real |
| **Riesgos** | Qué puede salir mal y qué harías | Riesgo sin plan B es solo preocupación |
| **Validación** | Cómo compruebas que cada paso quedó bien | Sin esto, "ya quedó" no significa nada |
| **Cómo se mide** | El número que dice si funcionó, con su valor de antes (p. ej. horas por semana antes y después) | Sin número, «acordado» no se puede comprobar |
| **Definición de terminado** | La prueba de que el proyecto cerró | Sin esto no cierra nunca |
| **Siguiente acción** | La primera cosa concreta, hoy | Un plan sin primer paso no arranca |

## Los dos campos que la gente salta

**"Fuera de alcance"** — es el campo que evita que un proyecto de tres semanas se vuelva de tres meses. Escribe explícitamente lo que NO vas a hacer, sobre todo lo que alguien podría razonablemente asumir que sí.

**"Siguiente acción"** — un plan de 14 pasos sin primera acción concreta se queda en el cajón. Debe ser algo que alguien pueda hacer hoy, en menos de una hora, sin pedir permiso.

## Dónde se guarda

Con tu «sí», el plan va a la carpeta de su proyecto, `~/thw/proyectos/<proyecto>/AAAA-MM-DD-plan-tema.md`; si todavía no hay proyecto, ofrece crearlo con «nuevo proyecto» o guárdalo en `~/thw/inbox/AAAA-MM-DD-plan-tema.md` (si `~/thw/` no existe, la crea tras tu «sí» y dice la ruta). También propone añadir a `~/thw/SEGUIMIENTO.md` un renglón con la fecha de la primera revisión: `- [ ] AAAA-MM-DD (revisar) · qué plan · qué se vería si va bien`.

Si tienes un gestor conectado, Linear, Plane o Todoist (`thw:setup`), ofrece además crear el plan como proyecto y cada paso como tarea, con `thw:proyecto` (pone la plantilla y revisa tus reglas). Enseña la lista antes y espera tu «sí»; sin gestor, el archivo basta.

## Un responsable por paso

Suele ser tú. Si delegas (pareja, proveedor, asistente), ponle el nombre o el rol: no "entre los dos". **Una sola persona por paso.**

Si esa persona todavía no ha dicho que sí, va marcada «(propuesto)» y el primer paso es preguntarle.

Si nadie puede hacerlo, ese paso todavía no se puede ejecutar y el plan te lo acaba de decir.

## Errores comunes

| Error | Qué pasa | Qué hacer |
|---|---|---|
| Plan con opciones adentro | Nadie ejecuta, todos esperan que decidas | Decide antes, aterriza después |
| Sin "fuera de alcance" | El proyecto crece hasta que nadie lo termina | Escríbelo, aunque parezca obvio |
| Responsable colectivo | Nadie lo hace | Una persona por paso |
| Pasos del tamaño de un proyecto | "Implementar el sistema" no es un paso | Si no cabe en una semana, pártelo |
| Sin validación por paso | Todo "ya quedó" y nada funciona | Cada paso lleva su forma de comprobarse |
| Fechas sin dependencias | Se atora en el paso 2 y el calendario ya no sirve | Marca qué depende de qué antes de poner fechas |

## Errores de tamaño

Un plan de 40 pasos casi siempre es tres planes. Un plan de 2 pasos casi siempre es una tarea, no un plan.

**Rango sano: 5 a 15 pasos.** Fuera de ahí, revisa si estás aterrizando una o varias cosas.

## Cómo se conecta

`contexto` → `descargar` → `decidir` → tu aprobación → **`aterrizar`** → elegir formato del entregable → `wrap-it-up`

El plan dice *qué se hace*. El formato del entregable (correo, propuesta, manual, deck, checklist) es una decisión aparte y viene después.

## Cómo aprende este skill

- **Antes de empezar**, lee `~/thw/aprendizajes/aterrizar.md` si existe y aplica lo que diga.
- **Al terminar**, si te corrigieron («así no, hazlo así») o algo funcionó y vale repetirlo, propón una entrada. Enséñala y añádela solo con tu «sí». Si el archivo no existe (o `~/thw/`), lo crea tras tu «sí», te dice la ruta y usa este formato:
  ```
  ## AAAA-MM-DD · título corto
  - Qué pasó: qué se pidió y qué salió
  - Qué aprendimos: qué funcionó o qué falló
  - Qué cambia: qué hacer distinto la próxima vez (una línea)
  ```
- Nunca anotes datos de clientes, nombres, montos, contraseñas ni código.
