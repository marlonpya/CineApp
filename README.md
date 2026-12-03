# Cine App: simulacro resuelto de la T2

[![Compilar](https://github.com/marlonpya/CineApp-T2/actions/workflows/compilar.yml/badge.svg?branch=t2)](https://github.com/marlonpya/CineApp-T2/actions/workflows/compilar.yml?query=branch%3At2)

Simulacro resuelto de la **T2** de *Desarrollo de Aplicaciones Móviles II* (CIBERTEC). Tiene la misma estructura, pantallas y rúbrica que el examen. Evalúa las clases 5 a 8: MVVM, SwiftData, async/await y cuadrículas.

| Rama | Contenido |
|---|---|
| [`t2-init`](https://github.com/marlonpya/CineApp-T2/tree/t2-init) (por defecto) | Proyecto base: el punto de partida, igual al del examen |
| **`t2`** (esta) | Solución resuelta |

> **Simulacro público.** Úsalo como guía: en el examen puedes consultarlo. Intenta cada pregunta antes de mirar la solución. La guía de sustentación está en [SUSTENTACION.md](SUSTENTACION.md).

## Restricciones
- **SwiftUI** con **Swift**, destino mínimo **iOS 17**, sin librerías externas, sin internet.
- Código en **inglés**; textos de la interfaz y comentarios en **español**.
- **MVVM** con `@Observable` para Cartelera; **SwiftData** para Mis funciones.

## Flujo
```
TabView
├─ Cartelera ──(tarjeta)──▶ Detalle ──(Registrar función)──▶ Formulario ──(Guardar: insert + dismiss)
│    ├─ Cargando (2 s) / Error + Reintentar
│    └─ Picker por categoría + cuadrícula
└─ Mis funciones: @Query, swipe para eliminar
```

## Qué trae el proyecto base y qué construye el alumno
| Archivo | Base | Lo hace el alumno |
|---|---|---|
| `Models/Movie.swift` | ✅ | — |
| `Data/SampleMovies.swift` | ✅ 12 elementos | — |
| `Services/MovieService.swift` | ✅ 2 s, error simulado | — |
| `Models/ScreeningLog.swift` | — | P04 |
| `ViewModels/MoviesViewModel.swift` | — | P02, P03 |
| `Views/MovieCard.swift`, `MoviesView.swift` | — | P01, P02, P03 |
| `Views/MovieDetailView.swift`, `ScreeningLogFormView.swift` | — | P05 (P04 al guardar) |
| `Views/ScreeningLogsView.swift` | — | P04 |
| `ContentView.swift` | Pantalla de inicio | P05 (TabView) |

## Rúbrica resumida
| P | Qué se evalúa |
|---|---|
| P01 | `ScrollView` + `LazyVGrid` adaptable (mín. 150) y `MovieCard` reutilizable |
| P02 | `MoviesViewModel` `@Observable` con `filteredMovies` y `Picker` por categoría |
| P03 | `load()` async: `ProgressView`, error con Reintentar, interruptor «Simular error» |
| P04 | `@Model ScreeningLog`, `modelContainer`, `insert`, `@Query` ordenada y eliminar con swipe |
| P05 | `TabView`, detalle por valor y formulario con validaciones, `.alert` y `dismiss` |

## Validaciones del formulario
- La nota no puede estar vacía; mínimo 10 y máximo 120 caracteres.
- La fecha no puede ser futura (`DatePicker` con `in: ...Date.now`).
