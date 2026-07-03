import SwiftUI

struct HomeView: View {
    @Environment(ContentStore.self) private var store
    @State private var drillCards: [ScenarioCard]?

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer()
                Image(systemName: "shield.lefthalf.filled")
                    .font(.system(size: 64))
                    .foregroundStyle(.tint)
                Text("Pushback")
                    .font(.largeTitle.bold())
                Text("Verbal self-defense training")
                    .foregroundStyle(.secondary)
                if let result = OnboardingResult.load() {
                    Text("\(result.profile.symbol) \(result.profile.displayName) → The Anchor")
                        .font(.subheadline.weight(.medium))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(.quinary, in: Capsule())
                }
                Spacer()
                Button {
                    drillCards = store.drill()
                } label: {
                    Text("Start Drill")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                }
                .buttonStyle(.borderedProminent)

                Text("\(store.cards.count) scenarios · \(store.tactics.count) tactics")
                    .font(.footnote)
                    .foregroundStyle(.secondary)

                #if DEBUG
                Button("Reset onboarding") {
                    UserDefaults.standard.set(false, forKey: "hasCompletedOnboarding")
                    UserDefaults.standard.removeObject(forKey: OnboardingResult.storageKey)
                }
                .font(.footnote)
                .foregroundStyle(.tertiary)
                #endif
            }
            .padding(24)
            .fullScreenCover(item: Binding(
                get: { drillCards.map(Drill.init) },
                set: { drillCards = $0?.cards }
            )) { drill in
                DrillView(cards: drill.cards)
            }
        }
    }
}

private struct Drill: Identifiable {
    let cards: [ScenarioCard]
    var id: String { cards.map(\.id).joined() }
}
