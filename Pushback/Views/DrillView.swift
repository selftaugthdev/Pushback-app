import SwiftUI

struct DrillView: View {
    @Environment(ContentStore.self) private var store
    @Environment(\.dismiss) private var dismiss

    let cards: [ScenarioCard]
    @State private var index = 0
    @State private var shuffled: [ResponseOption] = []
    @State private var picked: ResponseOption?

    private var card: ScenarioCard { cards[index] }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text(card.setup)
                        .foregroundStyle(.secondary)

                    Text(card.line)
                        .font(.title3.weight(.medium))
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(.quaternary, in: RoundedRectangle(cornerRadius: 16))

                    ForEach(shuffled, id: \.self) { option in
                        Button {
                            guard picked == nil else { return }
                            withAnimation { picked = option }
                        } label: {
                            Text(option.text)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                                .background(background(for: option), in: RoundedRectangle(cornerRadius: 12))
                        }
                        .buttonStyle(.plain)
                    }

                    if let picked {
                        feedbackSection(picked)
                    }
                }
                .padding()
            }
            .navigationTitle("\(index + 1) / \(cards.count)")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
            }
            .onAppear { shuffle() }
        }
    }

    @ViewBuilder
    private func feedbackSection(_ picked: ResponseOption) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Label(
                picked.style == .assertive ? "Assertive" : picked.style == .doormat ? "Doormat" : "Aggressive",
                systemImage: picked.style == .assertive ? "checkmark.shield.fill" : "xmark.shield"
            )
            .font(.headline)
            .foregroundStyle(picked.style == .assertive ? .green : .orange)

            Text(picked.feedback)

            if let tactic = store.tactic(for: card) {
                Text("Tactic: \(tactic.name)")
                    .font(.subheadline.weight(.semibold))
            }
            Text(card.rationale)
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Button(index + 1 < cards.count ? "Next" : "Finish") {
                if index + 1 < cards.count {
                    index += 1
                    shuffle()
                } else {
                    dismiss()
                }
            }
            .buttonStyle(.borderedProminent)
            .frame(maxWidth: .infinity)
        }
        .padding(.top, 8)
    }

    private func background(for option: ResponseOption) -> some ShapeStyle {
        guard let picked else { return AnyShapeStyle(.quinary) }
        if option == picked {
            return AnyShapeStyle(option.style == .assertive ? Color.green.opacity(0.2) : Color.orange.opacity(0.2))
        }
        if option.style == .assertive {
            return AnyShapeStyle(Color.green.opacity(0.12))
        }
        return AnyShapeStyle(.quinary)
    }

    private func shuffle() {
        picked = nil
        shuffled = card.responses.shuffled()
    }
}
