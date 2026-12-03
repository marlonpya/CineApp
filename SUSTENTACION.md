# Guía de sustentación: Cine App (T2)

Cada integrante sustenta **una pregunta sorteada** (P01 a P05): explica su código y responde una variación.

## P01 · Cuadrícula y tarjeta
1. **¿Por qué el `LazyVGrid` está dentro de un `ScrollView`?** Porque `LazyVGrid` no tiene scroll propio (a diferencia de `List`); sin el `ScrollView` se corta en la pantalla.
2. **¿Qué hace `GridItem(.adaptive(minimum: 150))`?** Pone tantas columnas de al menos 150 pt como quepan: 2 en un iPhone vertical, más en horizontal o en iPad.
3. **¿Qué ventaja tiene «Lazy»?** Crea cada tarjeta solo cuando está por aparecer en pantalla.
4. **Variación:** cambia a 3 columnas fijas. *Esperado:* `[GridItem(.fixed(110)), GridItem(.fixed(110)), GridItem(.fixed(110))]`.

## P02 · ViewModel y filtro
1. **¿Por qué la lógica está en `MoviesViewModel` y no en la vista?** La vista solo dibuja; el ViewModel guarda los datos, el filtro y la carga (MVVM).
2. **¿Qué es `filteredMovies`?** Una propiedad calculada: si `selectedCategory` es `nil` devuelve todo; si no, filtra por categoría. Se recalcula sola.
3. **¿Por qué el `tag` del Picker usa `Optional(category)`?** Porque la selección es `Category?`; cada `tag` debe ser del mismo tipo. «Todas» es `Category?.none`.
4. **Variación:** muestra cuántos elementos hay en el filtro actual. *Esperado:* `viewModel.filteredMovies.count` en un `Text`.

## P03 · Carga asíncrona
1. **¿Por qué la app no se congela durante los 2 segundos?** Porque `fetchMovies` es `async`: con `await` la tarea espera sin bloquear el hilo principal.
2. **¿Por qué el ViewModel lleva `@MainActor`?** Porque `state` y la lista cambian la pantalla, y la UI solo se actualiza en el hilo principal.
3. **¿Qué ventaja tiene `.task` frente a `onAppear` con un `Task`?** `.task` cancela la carga sola si la vista desaparece.
4. **¿Por qué Reintentar usa `Task { }`?** Porque la acción de un botón no es `async`.
5. **Variación:** que la carga tarde 3 segundos. *Esperado:* explicar que el tiempo está en el servicio (`Task.sleep`), no en la vista.

## P04 · SwiftData
1. **¿Por qué `ScreeningLog` es una clase con `@Model` y `Movie` un struct?** `@Model` solo funciona con clases: SwiftData sigue cada objeto por su identidad y observa sus cambios. `Movie` solo transporta datos.
2. **¿Qué hace `.modelContainer(for: ScreeningLog.self)`?** Crea la base de datos y deja el `modelContext` disponible para todas las vistas.
3. **¿Cómo se actualiza la lista sin recargarla?** `@Query` vuelve a dibujar la vista cada vez que se inserta o elimina un registro.
4. **¿Dónde se guarda y dónde se borra?** `context.insert` en el formulario y `context.delete` en el swipe. SwiftData guarda solo (autosave).
5. **Variación:** ordenar por nombre en vez de por fecha. *Esperado:* `@Query(sort: \ScreeningLog.movieName)`.

## P05 · Navegación y formulario
1. **¿Cómo llega el detalle a saber qué mostrar?** `NavigationLink(value:)` envía el elemento y `navigationDestination(for: Movie.self)` crea el detalle.
2. **¿Por qué la tarjeta no se ve azul?** Por `.buttonStyle(.plain)` en el `NavigationLink`.
3. **¿Cómo se impide una fecha futura?** `DatePicker(..., in: ...Date.now, ...)`; además `validate()` lo revisa.
4. **¿Qué pasa al guardar con datos válidos?** Se inserta el registro y `dismiss()` regresa al detalle.
5. **Variación:** que la nota no supere 80 caracteres. *Esperado:* cambiar la regla en `validate()`.
