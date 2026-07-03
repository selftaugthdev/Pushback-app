import Foundation
import Observation

struct OnboardingResult: Codable {
    let goal: String
    let arena: String
    let pains: [String]
    let profile: ConflictProfile
    let feelsUnsafe: Bool
    let completedAt: Date

    static let storageKey = "onboardingResult"

    static func load() -> OnboardingResult? {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return nil }
        return try? JSONDecoder().decode(OnboardingResult.self, from: data)
    }
}

@Observable
final class OnboardingState {
    enum Step: Hashable {
        case welcome, goal, arena, pains
        case quiz(Int)
        case safety, processing, reveal, plan, paywall
    }

    let steps: [Step] = [.welcome, .goal, .arena, .pains]
        + OnboardingCopy.quiz.map { .quiz($0.id) }
        + [.safety, .processing, .reveal, .plan, .paywall]

    private(set) var index = 0

    var goal: String?
    var arena: String?
    var pains: Set<String> = []
    var quizAnswers: [Int: ConflictProfile] = [:]
    var feelsUnsafe = false

    var currentStep: Step { steps[index] }
    var progress: Double { Double(index) / Double(steps.count - 1) }

    // Back navigation stops at the processing screen: the reveal should feel
    // computed-once, and re-answering the quiz after seeing the profile
    // invites gaming the result.
    var canGoBack: Bool {
        index > 0 && !steps[..<index].contains(.processing)
    }

    var profile: ConflictProfile {
        let tally = Dictionary(grouping: quizAnswers.values) { $0 }.mapValues(\.count)
        let priority: [ConflictProfile] = [.appeaser, .ghost, .volcano, .anchor]
        return priority.max { (tally[$0] ?? 0) < (tally[$1] ?? 0) } ?? .appeaser
    }

    func advance() {
        guard index < steps.count - 1 else { return }
        index += 1
    }

    func back() {
        guard canGoBack else { return }
        index -= 1
    }

    func complete() {
        let result = OnboardingResult(
            goal: goal ?? "unknown",
            arena: arena ?? "family",
            pains: Array(pains),
            profile: profile,
            feelsUnsafe: feelsUnsafe,
            completedAt: .now
        )
        if let data = try? JSONEncoder().encode(result) {
            UserDefaults.standard.set(data, forKey: OnboardingResult.storageKey)
        }
        UserDefaults.standard.set(true, forKey: "hasCompletedOnboarding")
    }
}
