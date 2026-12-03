import Foundation
import Observation

// Estados de la carga del catálogo
enum LoadState {
    case loading
    case loaded
    case failed(String)
}

// P02 y P03: ViewModel de la pestaña Cartelera.
// @MainActor: todo lo que cambia la pantalla ocurre en el hilo principal.
@Observable
@MainActor
final class MoviesViewModel {
    private(set) var state: LoadState = .loading
    private(set) var movies: [Movie] = []

    var selectedCategory: Category?   // nil = "Todas"
    var simulateError = false         // interruptor del menú de la barra

    private let service = MovieService()

    // P02: propiedad calculada con el filtro por categoría
    var filteredMovies: [Movie] {
        guard let category = selectedCategory else { return movies }
        return movies.filter { $0.category == category }
    }

    // P03: carga asíncrona con manejo de errores
    func load() async {
        state = .loading
        do {
            movies = try await service.fetchMovies(simulateError: simulateError)
            state = .loaded
        } catch is CancellationError {
            // La vista desapareció antes de terminar: no es un error para el usuario.
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
