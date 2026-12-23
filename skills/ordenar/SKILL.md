---
name: ordenar
description: Úsalo cuando la persona quiere poner orden en sus archivos sueltos — «ordena mis archivos», «tengo un desmadre en Descargas», «organiza mi escritorio», «acomoda esto en proyectos y recursos», «arma mi biblioteca», «no encuentro nada». Revisa una carpeta, propone a dónde va cada cosa (proyectos, áreas, biblioteca o archivo), mueve solo con su «sí», nunca borra y deja cómo deshacerlo. Frase para llamarlo: «ordena mis archivos».
---

# ordenar

## Qué es

Pasar de «todo suelto» a cuatro cajones, una carpeta a la vez:

| Cajón | Qué va | Dónde queda |
|---|---|---|
| **Proyectos** | Lo de algo con meta y fecha de fin (una mudanza, una cotización, un curso que estás dando) | `~/thw/proyectos/<nombre>/` |
| **Áreas** | Lo de algo que se mantiene y no termina (salud, casa, clientes, impuestos) | `~/thw/areas/<nombre>/` |
| **Biblioteca** | Lo de terceros o lo que sirve en más de un proyecto (plantillas, manuales, estudios, normas, lecturas) | `~/thw/biblioteca/<tipo>/` y una fila en `biblioteca/indice.md` |
| **Archivo** | Lo que ya terminó o no tocas hace más de un año | `~/thw/archivo/<año>/` |

Lo que no está claro va a `~/thw/inbox/`: mejor preguntar después que adivinar mal. Todo queda dentro de `~/thw`, así Obsidian lo ve.

## Reglas

1. **Nunca borrar.** Solo mover. Lo que sobra va a `archivo/`. Si la persona pide borrar, dile que lo haga ella a mano después de revisar `archivo/`.
2. **Nada se mueve sin «sí».** Primero el plan completo; después los movimientos.
3. **Siempre se puede deshacer.** Cada ronda deja `~/thw/archivo/AAAA-MM-DD-movimientos.md` con una línea por archivo: `origen → destino`. Con «deshaz el orden», regresa todo lo de esa lista a su lugar.
4. **Decide por el nombre, no por el contenido.** Usa nombre, tipo y fecha de cambio. No abras archivos salvo que la persona lo pida para uno en particular. Si por el nombre parece de un cliente, con montos o con claves (contratos, estados de cuenta, identificaciones, contraseñas), no lo abras y márcalo 🔴 en el plan: la persona decide dónde va.
5. **Una carpeta y máximo 50 cosas por ronda.** Si hay más, haz las 50 más recientes y di cuántas quedan para otra ronda.
6. **No toques** carpetas de apps o de sistema (Library, AppData, Applications, Archivos de programa), carpetas ocultas (las que empiezan con punto), repositorios de código (si tienen `.git`, se mueven enteros o no se mueven) ni lo que está dentro de `~/thw`.
7. **Archivos de más de 500 MB se quedan donde están**, en una lista aparte, porque llenarían la carpeta de Obsidian.
8. **Opciones numeradas, siempre**, como lista en texto, nunca con ventana de botones. Igual en Claude Code y en Codex.

## Pasos

1. **Lee** `~/thw/aprendizajes/ordenar.md` si existe. Lee también los proyectos y áreas que ya hay (`~/thw/proyectos/`, `~/thw/areas/`, `~/thw/ontologia.md` y, si responde, tu gestor de tareas) para usar sus nombres.
2. **Pregunta qué carpeta**: 1. Descargas · 2. Escritorio · 3. Documentos · 4. Otra (escribe la ruta). Si no existe `~/thw`, pide «sí» para crearla con las carpetas de `thw:setup` (Paso 1).
3. **Lista** la carpeta (solo el primer nivel): nombre, tipo, tamaño y fecha de cambio.
4. **Enseña el plan** en una tabla: archivo · cajón · carpeta destino · por qué (5 palabras). Agrupa: primero lo que va a proyectos, luego áreas, biblioteca, archivo, inbox y al final lo 🔴 y lo grande que se queda. Si propones una carpeta nueva de proyecto o área, dilo arriba de la tabla.
5. **Pregunta**: 1. Muévelo así · 2. Cambiar algunas filas (dime cuáles) · 3. No mover nada.
6. **Mueve** con su «sí». Si ya existe un archivo con ese nombre en el destino, agrega la fecha al nombre; nunca lo reemplaces. Escribe la lista de movimientos (regla 3).
7. **Comprueba**: cuenta los archivos que llegaron a cada cajón y que la carpeta de origen ya no los tiene. Di el resultado en 3 líneas: cuántos se movieron por cajón, cuántos quedan en inbox y cómo deshacerlo («deshaz el orden»).
8. **Ofrece una vez**: 1. Otra ronda u otra carpeta · 2. Revisar el inbox ahora (5 minutos) · 3. Ya.

## Cómo se conecta

- «nuevo proyecto» crea el proyecto o el área con su plantilla; si en el plan sale un proyecto que merece tarjeta, ofrécelo al final, una vez.
- «revisión semanal» revisa cada semana que el inbox no crezca y que nada quede fuera de lugar.
- Es la misión 7 de «siguiente misión».

## Cómo aprende este skill

- **Antes de empezar**, lee `~/thw/aprendizajes/ordenar.md` si existe y aplica lo que diga (por ejemplo, «los PDF de facturas van a áreas/impuestos»).
- **Al terminar**, si la persona cambió filas del plan, propón una entrada con la regla que se repite. Enséñala y añádela solo con su «sí»:
  ```
  ## AAAA-MM-DD · título corto
  - Qué pasó: qué carpeta y qué se cambió del plan
  - Qué aprendimos: la regla que la persona usa
  - Qué cambia: cómo clasificar la próxima vez (una línea)
  ```
- Nunca anotes datos de clientes, nombres, montos, contraseñas ni código.
