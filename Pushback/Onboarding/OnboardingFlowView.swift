import SwiftUI

struct OnboardingFlowView: View {
    @State private var state = OnboardingState()
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false

    var body: some View {
        VStack(spacing: 0) {
            header
            stepView
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .transition(.asymmetric(insertion: .move(edge: .trailing).combined(with: .opacity),
                                        removal: .move(edge: .leading).combined(with: .opacity)))
                .id(state.currentStep)
        }
        .animation(.snappy, value: state.currentStep)
    }

    private var header: some View {
        HStack(spacing: 12) {
            Button {
                state.back()
            } label: {
                Image(systemName: "chevron.left")
                    .font(.headline)
            }
            .opacity(state.canGoBack ? 1 : 0)
            .disabled(!state.canGoBack)

            ProgressView(value: state.progress)
                .tint(.accentColor)
        }
        .padding(.horizontal)
        .padding(.top, 8)
    }

    @ViewBuilder
    private var stepView: some View {
        switch state.currentStep {
        case .welcome:
            WelcomeStepView(state: state)
        case .goal:
            ChoiceStepView(
                state: state,
                title: OnboardingCopy.goalQuestion,
                subtitle: nil,
                options: OnboardingCopy.goalOptions,
                selection: { state.goal == $0.id },
                select: { state.goal = $0.id; state.advance() },
                continueButton: nil
            )
        case .arena:
            ChoiceStepView(
                state: state,
                title: OnboardingCopy.arenaQuestion,
                subtitle: nil,
                options: OnboardingCopy.arenaOptions,
                selection: { state.arena == $0.id },
                select: { state.arena = $0.id; state.advance() },
                continueButton: nil
            )
        case .pains:
            ChoiceStepView(
                state: state,
                title: OnboardingCopy.painsQuestion,
                subtitle: OnboardingCopy.painsSubtitle,
                options: OnboardingCopy.painOptions,
                selection: { state.pains.contains($0.id) },
                select: { option in
                    if state.pains.contains(option.id) {
                        state.pains.remove(option.id)
                    } else {
                        state.pains.insert(option.id)
                    }
                },
                continueButton: ("Sounds like me", { state.advance() })
            )
        case .quiz(let id):
            ScenarioQuizStepView(state: state, question: OnboardingCopy.quiz[id])
        case .safety:
            SafetyStepView(state: state)
        case .processing:
            ProcessingStepView(state: state)
        case .reveal:
            ProfileRevealStepView(state: state)
        case .plan:
            PlanStepView(state: state)
        case .paywall:
            PaywallView {
                state.complete()
                hasCompletedOnboarding = true
            }
        }
    }
}

struct WelcomeStepView: View {
    let state: OnboardingState

    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            Image(systemName: "shield.lefthalf.filled")
                .font(.system(size: 72))
                .foregroundStyle(.tint)
            Text("Never freeze mid-argument again.")
                .font(.largeTitle.bold())
                .multilineTextAlignment(.center)
            Text("Learn to spot manipulation and answer it calmly — in 3 minutes a day.")
                .font(.title3)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Spacer()
            PrimaryButton(title: "Get Started") { state.advance() }
        }
        .padding(24)
    }
}

struct ChoiceStepView: View {
    let state: OnboardingState
    let title: String
    let subtitle: String?
    let options: [ChoiceOption]
    let selection: (ChoiceOption) -> Bool
    let select: (ChoiceOption) -> Void
    let continueButton: (String, () -> Void)?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(title)
                .font(.title.bold())
                .padding(.top, 24)
            if let subtitle {
                Text(subtitle)
                    .foregroundStyle(.secondary)
            }
            ScrollView {
                VStack(spacing: 10) {
                    ForEach(options) { option in
                        Button {
                            select(option)
                        } label: {
                            HStack(spacing: 12) {
                                Text(option.emoji)
                                Text(option.label)
                                    .fontWeight(.medium)
                                    .multilineTextAlignment(.leading)
                                Spacer()
                                if selection(option) {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundStyle(.tint)
                                }
                            }
                            .padding()
                            .background(
                                selection(option) ? AnyShapeStyle(Color.accentColor.opacity(0.15)) : AnyShapeStyle(.quinary),
                                in: RoundedRectangle(cornerRadius: 14)
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            if let (label, action) = continueButton {
                PrimaryButton(title: label, action: action)
            }
        }
        .padding(.horizontal, 24)
        .padding(.bottom, 16)
    }
}

struct PrimaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
        }
        .buttonStyle(.borderedProminent)
    }
}
