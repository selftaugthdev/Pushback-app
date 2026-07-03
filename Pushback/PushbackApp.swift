import SwiftUI

@main
struct PushbackApp: App {
    @State private var store = ContentStore()

    var body: some Scene {
        WindowGroup {
            HomeView()
                .environment(store)
        }
    }
}
