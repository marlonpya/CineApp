import SwiftUI

// P05: dos pestañas
struct ContentView: View {
    var body: some View {
        TabView {
            MoviesView()
                .tabItem { Label("Cartelera", systemImage: "film") }
            ScreeningLogsView()
                .tabItem { Label("Mis funciones", systemImage: "ticket") }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: ScreeningLog.self, inMemory: true)
}
