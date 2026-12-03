import SwiftUI

// Punto de partida de la T2.
// Ya tienes listos: Models/Movie.swift, Data/SampleMovies.swift
// y Services/MovieService.swift. Lee el enunciado y empieza por aquí.
struct ContentView: View {
    var body: some View {
        ContentUnavailableView("Cine App",
                               systemImage: "film",
                               description: Text("Proyecto base de la T2. Reemplaza esta vista según el enunciado."))
    }
}

#Preview {
    ContentView()
}
