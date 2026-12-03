import Foundation

// Errores del servicio
enum MovieServiceError: LocalizedError {
    case noConnection

    var errorDescription: String? {
        "No se pudieron cargar las películas. Revisa tu conexión e inténtalo de nuevo."
    }
}

// Servicio SIMULADO: se comporta como un servidor lento, pero funciona sin internet.
struct MovieService {
    // Tarda 2 segundos. Si `simulateError` es true, falla con `noConnection`.
    func fetchMovies(simulateError: Bool) async throws -> [Movie] {
        try await Task.sleep(for: .seconds(2))
        if simulateError { throw MovieServiceError.noConnection }
        return SampleMovies.all
    }
}
