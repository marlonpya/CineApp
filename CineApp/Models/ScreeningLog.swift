import Foundation
import SwiftData

// P04: una función registrada. Es @Model (clase) porque SwiftData lo guarda en el teléfono.
@Model
final class ScreeningLog {
    var movieName: String
    var categoryName: String
    var date: Date
    var note: String

    init(movieName: String, categoryName: String, date: Date, note: String) {
        self.movieName = movieName
        self.categoryName = categoryName
        self.date = date
        self.note = note
    }
}
