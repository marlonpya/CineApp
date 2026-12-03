import SwiftUI
import SwiftData

@main
struct CineAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        // P04: crea la base de datos de SwiftData para ScreeningLog
        .modelContainer(for: ScreeningLog.self)
    }
}
