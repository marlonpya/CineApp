import SwiftUI

struct MoviesView: View {
    @State private var viewModel = MoviesViewModel()

    // P01: columnas adaptables de al menos 150 pt
    private let columns = [GridItem(.adaptive(minimum: 150), spacing: 16)]

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Cartelera")
                .navigationDestination(for: Movie.self) { movie in
                    MovieDetailView(movie: movie)
                }
                .toolbar {
                    // P03: interruptor para probar el error
                    Menu {
                        Toggle("Simular error", isOn: $viewModel.simulateError)
                    } label: {
                        Image(systemName: "ellipsis.circle")
                    }
                }
                // P03: carga al aparecer la vista; se cancela sola al salir
                .task {
                    await viewModel.load()
                }
        }
    }

    // P03: un switch sobre el estado
    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView("Cargando películas…")

        case .failed(let message):
            ContentUnavailableView {
                Label("Sin conexión", systemImage: "wifi.exclamationmark")
            } description: {
                Text(message)
            } actions: {
                Button("Reintentar") {
                    Task { await viewModel.load() }
                }
                .buttonStyle(.borderedProminent)
            }

        case .loaded:
            ScrollView {
                // P02: filtro por categoría
                Picker("Categoría", selection: $viewModel.selectedCategory) {
                    Text("Todas").tag(Category?.none)
                    ForEach(Category.allCases) { category in
                        Text(category.title).tag(Optional(category))
                    }
                }
                .pickerStyle(.segmented)
                .padding(.bottom, 8)

                // P01: cuadrícula
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(viewModel.filteredMovies) { movie in
                        // P05: navegación por valor al detalle
                        NavigationLink(value: movie) {
                            MovieCard(movie: movie)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    MoviesView()
        .modelContainer(for: ScreeningLog.self, inMemory: true)
}
