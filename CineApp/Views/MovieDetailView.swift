import SwiftUI

// P05: detalle
struct MovieDetailView: View {
    let movie: Movie

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                RoundedRectangle(cornerRadius: 24)
                    .fill(movie.category.color.gradient)
                    .frame(height: 220)
                    .overlay {
                        Image(systemName: movie.symbol)
                            .font(.system(size: 90))
                            .foregroundStyle(.white)
                    }

                LabeledContent("Categoría", value: movie.category.title)
                LabeledContent("Duración", value: movie.formattedMinutes)

                Text(movie.summary)

                NavigationLink {
                    ScreeningLogFormView(movie: movie)
                } label: {
                    Label("Registrar función", systemImage: "plus")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        }
        .navigationTitle(movie.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        MovieDetailView(movie: SampleMovies.all[0])
    }
    .modelContainer(for: ScreeningLog.self, inMemory: true)
}
