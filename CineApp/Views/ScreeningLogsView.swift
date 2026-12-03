import SwiftUI
import SwiftData

// P04: mis funciones guardadas con SwiftData
struct ScreeningLogsView: View {
    // Lee los registros y se actualiza sola cuando cambian. Más recientes primero.
    @Query(sort: \ScreeningLog.date, order: .reverse) private var logs: [ScreeningLog]
    @Environment(\.modelContext) private var context

    var body: some View {
        NavigationStack {
            Group {
                if logs.isEmpty {
                    ContentUnavailableView("Sin funciones",
                                           systemImage: "ticket",
                                           description: Text("Registra una función desde el detalle de una película."))
                } else {
                    List {
                        ForEach(logs) { log in
                            VStack(alignment: .leading, spacing: 4) {
                                Text(log.movieName).font(.headline)
                                Text("\(log.categoryName) · \(log.date.formatted(date: .abbreviated, time: .omitted))")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                                Text(log.note)
                                    .font(.subheadline)
                            }
                            .swipeActions {
                                Button("Eliminar", systemImage: "trash", role: .destructive) {
                                    context.delete(log)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Mis funciones")
        }
    }
}

#Preview {
    ScreeningLogsView()
        .modelContainer(for: ScreeningLog.self, inMemory: true)
}
