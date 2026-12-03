import SwiftUI

// Categoría. CaseIterable permite recorrerlas con Category.allCases (para el Picker).
enum Category: String, CaseIterable, Identifiable, Codable {
    case action
    case comedy
    case drama

    var id: Self { self }

    // Texto que ve el usuario
    var title: String {
        switch self {
        case .action: "Acción"
        case .comedy: "Comedia"
        case .drama: "Drama"
        }
    }

    // Color de las tarjetas de esta categoría
    var color: Color {
        switch self {
        case .action: .red
        case .comedy: .orange
        case .drama: .indigo
        }
    }
}

// Un elemento del catálogo. Es un struct: solo transporta datos (viene del "servidor").
struct Movie: Identifiable, Hashable, Codable {
    let id: Int
    let title: String
    let category: Category
    let minutes: Int
    let symbol: String       // ícono de SF Symbols
    let summary: String

    // Texto listo para mostrar, por ejemplo "120 min"
    var formattedMinutes: String {
        "\(minutes) min"
    }
}
