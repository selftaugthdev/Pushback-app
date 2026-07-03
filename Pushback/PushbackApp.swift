import SwiftUI

@main
struct PushbackApp: App {
    @State private var store = ContentStore()
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false

    var body: some Scene {
        WindowGroup {
            if hasCompletedOnboarding {
                HomeView()
                    .environment(store)
            } else {
                OnboardingFlowView()
                    .environment(store)
            }
        }
    }
}
