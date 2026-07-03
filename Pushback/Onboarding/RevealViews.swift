import SwiftUI
import UserNotifications

struct ProcessingStepView: View {
    let state: OnboardingState
    @State private var messageIndex = 0

    private let messages = [
        "Reading your answers…",
        "Mapping your conflict pattern…",
        "Building your profile…",
    ]

    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            ProgressView()
                .controlSize(.large)
            Text(messages[messageIndex])
                .font(.title3.weight(.medium))
                .contentTransition(.opacity)
            Spacer()
        }
        .task {
            for index in messages.indices.dropFirst() {
                try? await Task.sleep(for: .milliseconds(700))
                withAnimation { messageIndex = index }
            }
            try? await Task.sleep(for: .milliseconds(700))
            state.advance()
        }
    }
}

struct ProfileRevealStepView: View {
    let state: OnboardingState

    private var profile: ConflictProfile { state.profile }

    private var shareText: String {
        "My conflict profile is \(profile.displayName) \(profile.symbol) — “\(profile.tagline)” What's yours? Find out with Pushback."
        // TODO: append App Store link once the app is live.
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("Your conflict profile")
                    .font(.headline)
                    .foregroundStyle(.secondary)
                    .padding(.top, 24)

                Text(profile.symbol)
                    .font(.system(size: 72))
                Text(profile.displayName)
                    .font(.largeTitle.bold())
                Text(profile.tagline)
                    .font(.title3.weight(.medium))
                    .multilineTextAlignment(.center)

                infoBox(title: "What's really happening", text: profile.diagnosis)
                infoBox(title: "What it costs you", text: profile.cost)

                ShareLink(item: shareText) {
                    Label("Share my profile", systemImage: "square.and.arrow.up")
                        .font(.headline)
                }
                .padding(.top, 4)

                PrimaryButton(title: "Show me my plan") { state.advance() }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 16)
        }
    }

    private func infoBox(title: String, text: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.secondary)
            Text(text)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.quinary, in: RoundedRectangle(cornerRadius: 16))
    }
}

struct PlanStepView: View {
    let state: OnboardingState
    @State private var reminderRequested = false

    private var orderedModules: [String] {
        let arenaModule: [String: String] = [
            "family": "Guilt-Tripping & Obligation",
            "workplace": "Workplace Power Plays",
            "romantic": "Gaslighting",
            "friends": "Passive Aggression",
        ]
        let first = arenaModule[state.arena ?? "family", default: "Gaslighting"]
        let rest = ["Gaslighting", "Guilt-Tripping & Obligation", "DARVO & Blame Reversal",
                    "Passive Aggression", "Silent Treatment", "Is It Actually Manipulation?"]
            .filter { $0 != first }
        return ["Foundations: The Assertive Triangle", first] + rest
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text("Your path from \(state.profile.displayName) to The Anchor ⚓")
                    .font(.title.bold())
                    .padding(.top, 24)

                Text("Based on your answers, here's the order that hits your situation first.")
                    .foregroundStyle(.secondary)

                VStack(spacing: 8) {
                    ForEach(Array(orderedModules.enumerated()), id: \.offset) { index, module in
                        HStack(spacing: 12) {
                            Image(systemName: index == 0 ? "circle.dashed.inset.filled" : "lock.fill")
                                .foregroundStyle(index == 0 ? AnyShapeStyle(.tint) : AnyShapeStyle(.tertiary))
                            Text(module)
                                .fontWeight(index == 0 ? .semibold : .regular)
                            Spacer()
                        }
                        .padding()
                        .background(.quinary, in: RoundedRectangle(cornerRadius: 12))
                    }
                }

                Text("Techniques drawn from CBT and assertiveness-training research — practiced 3 minutes a day.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Repetition is what makes it stick.")
                        .font(.headline)
                    Text("Want a daily 3-minute reminder?")
                        .foregroundStyle(.secondary)
                    HStack {
                        Button(reminderRequested ? "Reminder on ✓" : "Remind me daily") {
                            requestNotifications()
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(reminderRequested)
                        Button("Not now") { state.advance() }
                            .buttonStyle(.plain)
                            .foregroundStyle(.secondary)
                            .padding(.leading, 12)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.quinary, in: RoundedRectangle(cornerRadius: 16))

                PrimaryButton(title: "Continue") { state.advance() }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 16)
        }
    }

    private func requestNotifications() {
        Task {
            let granted = (try? await UNUserNotificationCenter.current()
                .requestAuthorization(options: [.alert, .badge, .sound])) ?? false
            reminderRequested = granted
            // TODO: schedule the actual daily streak reminder once streaks exist.
        }
    }
}
