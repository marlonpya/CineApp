// Datos de ejemplo del "servidor". Funcionan sin internet.
enum SampleMovies {
    static let all: [Movie] = [
        Movie(id: 1, title: "Mad Max: Furia en el camino", category: .action, minutes: 120, symbol: "car.fill",
               summary: "Una persecución sin descanso por el desierto."),
        Movie(id: 2, title: "Top Gun: Maverick", category: .action, minutes: 131, symbol: "airplane",
               summary: "Un piloto veterano entrena a una nueva generación."),
        Movie(id: 3, title: "John Wick", category: .action, minutes: 101, symbol: "scope",
               summary: "Un exasesino vuelve a la acción."),
        Movie(id: 4, title: "Misión imposible", category: .action, minutes: 110, symbol: "bolt.fill",
               summary: "Un agente secreto debe limpiar su nombre."),
        Movie(id: 5, title: "Intensamente", category: .comedy, minutes: 95, symbol: "face.smiling.fill",
               summary: "Las emociones dentro de la mente de una niña."),
        Movie(id: 6, title: "Toy Story", category: .comedy, minutes: 81, symbol: "teddybear.fill",
               summary: "Los juguetes cobran vida cuando nadie los ve."),
        Movie(id: 7, title: "Shrek", category: .comedy, minutes: 90, symbol: "leaf.fill",
               summary: "Un ogro emprende un viaje para rescatar a una princesa."),
        Movie(id: 8, title: "Coco", category: .comedy, minutes: 105, symbol: "guitars.fill",
               summary: "Un niño viaja a la Tierra de los Muertos."),
        Movie(id: 9, title: "Titanic", category: .drama, minutes: 195, symbol: "ferry.fill",
               summary: "Una historia de amor a bordo del famoso barco."),
        Movie(id: 10, title: "Forrest Gump", category: .drama, minutes: 142, symbol: "figure.run",
               summary: "La vida extraordinaria de un hombre sencillo."),
        Movie(id: 11, title: "El rey león", category: .drama, minutes: 88, symbol: "crown.fill",
               summary: "Un joven león debe reclamar su lugar."),
        Movie(id: 12, title: "Interestelar", category: .drama, minutes: 169, symbol: "sparkles",
               summary: "Un viaje por el espacio para salvar a la humanidad.")
    ]
}
