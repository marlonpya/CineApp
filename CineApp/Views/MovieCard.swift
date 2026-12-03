import SwiftUI

// P01: tarjeta reutilizable de la cuadrícula
struct MovieCard: View {
    let movie: Movie

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            RoundedRectangle(cornerRadius: 16)
                .fill(movie.category.color.gradient)
                .frame(height: 110)
                .overlay {
                    Image(systemName: movie.symbol)
                        .font(.system(size: 40))
                        .foregroundStyle(.white)
                }

            Text(movie.title)
                .font(.headline)
                .lineLimit(2, reservesSpace: true)

            Text(movie.category.title)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    MovieCard(movie: SampleMovies.all[0])
        .frame(width: 170)
        .padding()
}
