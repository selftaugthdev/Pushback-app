import SwiftUI

struct ScenarioQuizStepView: View {
    let state: OnboardingState
    let question: ScenarioQuestion
    @State private var shuffled: [ScenarioAnswer] = []

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("What do you *actually* do?")
                .font(.title2.bold())
                .padding(.top, 24)

            Text(question.setup)
                .foregroundStyle(.secondary)

            Text(question.line)
                .font(.title3.weight(.medium))
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.quaternary, in: RoundedRectangle(cornerRadius: 16))

            ScrollView {
                VStack(spacing: 10) {
                    ForEach(shuffled) { answer in
                        Button {
                            state.quizAnswers[question.id] = answer.profile
                            state.advance()
                        } label: {
                            Text(answer.text)
                                .fontWeight(.medium)
                                .multilineTextAlignment(.leading)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                                .background(.quinary, in: RoundedRectangle(cornerRadius: 14))
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
        .padding(.horizontal, 24)
        .onAppear {
            if shuffled.isEmpty { shuffled = question.answers.shuffled() }
        }
    }
}

struct SafetyStepView: View {
    let state: OnboardingState
    @State private var showingResources = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("One important question first.")
                .font(.title.bold())
                .padding(.top, 24)

            Text("Pushback teaches you to stand your ground with difficult people. But if someone in your life makes you feel **unsafe** — not just uncomfortable — comebacks are not the right tool, and your safety comes first.")
                .foregroundStyle(.secondary)

            Spacer()

            VStack(spacing: 10) {
                Button {
                    state.feelsUnsafe = false
                    state.advance()
                } label: {
                    optionLabel("I'm safe — just dealing with difficult people")
                }
                .buttonStyle(.plain)

                Button {
                    state.feelsUnsafe = true
                    showingResources = true
                } label: {
                    optionLabel("Sometimes I don't feel safe")
                }
                .buttonStyle(.plain)
            }
            .padding(.bottom, 16)
        }
        .padding(.horizontal, 24)
        .sheet(isPresented: $showingResources, onDismiss: { state.advance() }) {
            SafetyResourcesView()
        }
    }

    private func optionLabel(_ text: String) -> some View {
        Text(text)
            .fontWeight(.medium)
            .multilineTextAlignment(.leading)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(.quinary, in: RoundedRectangle(cornerRadius: 14))
    }
}

struct SafetyResourcesView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Thank you for being honest.")
                        .font(.title2.bold())
                    Text("You're still welcome here — these skills can help. But please also know about resources built for situations like yours. Talking to someone is not overreacting.")
                        .foregroundStyle(.secondary)

                    // TODO: localize resources per storefront before launch.
                    resourceRow(title: "Immediate danger",
                                detail: "Call your local emergency number (112 in Europe, 911 in the US).")
                    resourceRow(title: "Find a helpline anywhere",
                                detail: "findahelpline.com lists free, confidential support lines worldwide.")
                    resourceRow(title: "US domestic violence hotline",
                                detail: "1-800-799-7233 · thehotline.org — 24/7, free, confidential.")

                    PrimaryButton(title: "Continue") { dismiss() }
                        .padding(.top, 8)
                }
                .padding(24)
            }
        }
        .interactiveDismissDisabled(false)
    }

    private func resourceRow(title: String, detail: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title).font(.headline)
            Text(detail).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.quinary, in: RoundedRectangle(cornerRadius: 14))
    }
}
