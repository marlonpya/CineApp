import SwiftUI
import SwiftData

// P04 y P05: formulario para registrar una función
struct ScreeningLogFormView: View {
    let movie: Movie

    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss

    @State private var date = Date.now
    @State private var note = ""
    @State private var errorMessage = ""
    @State private var showError = false

    var body: some View {
        Form {
            Section("Película") {
                Text(movie.title)
            }
            Section("Datos") {
                // Solo fechas pasadas o de hoy
                DatePicker("Fecha", selection: $date, in: ...Date.now, displayedComponents: .date)
                TextField("Nota (mínimo 10 caracteres)", text: $note, axis: .vertical)
                    .lineLimit(3...5)
            }
        }
        .navigationTitle("Registrar función")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Guardar", action: save)
            }
        }
        .alert("Datos incorrectos", isPresented: $showError) {
            Button("Entendido", role: .cancel) { }
        } message: {
            Text(errorMessage)
        }
    }

    // Devuelve el mensaje de la primera regla que falla, o nil si todo está bien
    private func validate() -> String? {
        let text = note.trimmingCharacters(in: .whitespacesAndNewlines)
        if text.isEmpty { return "La nota no puede estar vacía." }
        if text.count < 10 { return "La nota debe tener al menos 10 caracteres." }
        if text.count > 120 { return "La nota no puede tener más de 120 caracteres." }
        if date > .now { return "La fecha no puede ser futura." }
        return nil
    }

    private func save() {
        if let message = validate() {
            errorMessage = message
            showError = true
            return
        }
        // P04: guardar con SwiftData
        let log = ScreeningLog(movieName: movie.title,
                          categoryName: movie.category.title,
                          date: date,
                          note: note.trimmingCharacters(in: .whitespacesAndNewlines))
        context.insert(log)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        ScreeningLogFormView(movie: SampleMovies.all[0])
    }
    .modelContainer(for: ScreeningLog.self, inMemory: true)
}
