import SwiftUI

// Placeholder paywall. TODO before launch:
// 1. Add RevenueCat SDK via SPM and configure with the API key.
// 2. Create products in App Store Connect and mirror them in an RC offering.
// 3. Replace `Plan.all` with the fetched offering and wire purchase/restore.
struct PaywallView: View {
    let onComplete: () -> Void
    @State private var selectedPlan = Plan.all[0]

    struct Plan: Identifiable, Equatable {
        let id: String
        let name: String
        let price: String
        let detail: String
        let badge: String?

        static let all: [Plan] = [
            .init(id: "lifetime", name: "Lifetime", price: "€54.99",
                  detail: "One payment. Every module, forever.", badge: "BEST VALUE"),
            .init(id: "annual", name: "Annual", price: "€34.99/yr",
                  detail: "3-day free trial, then €34.99 per year.", badge: nil),
            .init(id: "weekly", name: "Weekly", price: "€4.99/wk",
                  detail: "Billed weekly. Cancel anytime.", badge: nil),
        ]
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button {
                    onComplete()
                } label: {
                    Image(systemName: "xmark")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.tertiary)
                }
                Spacer()
            }
            .padding(.horizontal)
            .padding(.top, 8)

            ScrollView {
                VStack(spacing: 20) {
                    Image(systemName: "shield.lefthalf.filled")
                        .font(.system(size: 48))
                        .foregroundStyle(.tint)
                    Text("Stop rehearsing arguments at 2 AM.")
                        .font(.title.bold())
                        .multilineTextAlignment(.center)
                    Text("Train the calm, assertive response until it's the one that shows up on its own.")
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)

                    VStack(alignment: .leading, spacing: 8) {
                        benefitRow("All modules, unlocked in your personalized order")
                        benefitRow("Hundreds of real-life scenario drills")
                        benefitRow("The Tactic Codex — every manipulation pattern, explained")
                        benefitRow("Spaced repetition that makes it automatic")
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    VStack(spacing: 10) {
                        ForEach(Plan.all) { plan in
                            planCard(plan)
                        }
                    }

                    PrimaryButton(title: selectedPlan.id == "annual" ? "Start my free trial" : "Unlock Pushback") {
                        // TODO: RevenueCat purchase(package:) goes here.
                        onComplete()
                    }

                    Button("Restore purchases") {
                        // TODO: RevenueCat restorePurchases() goes here.
                    }
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                }
                .padding(24)
            }
        }
    }

    private func benefitRow(_ text: String) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(.tint)
            Text(text)
        }
    }

    private func planCard(_ plan: Plan) -> some View {
        Button {
            selectedPlan = plan
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 8) {
                        Text(plan.name).font(.headline)
                        if let badge = plan.badge {
                            Text(badge)
                                .font(.caption2.weight(.bold))
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(.tint, in: Capsule())
                                .foregroundStyle(.white)
                        }
                    }
                    Text(plan.detail)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Text(plan.price).font(.headline)
            }
            .padding()
            .background(
                selectedPlan == plan ? AnyShapeStyle(Color.accentColor.opacity(0.15)) : AnyShapeStyle(.quinary),
                in: RoundedRectangle(cornerRadius: 14)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .strokeBorder(selectedPlan == plan ? Color.accentColor : .clear, lineWidth: 1.5)
            )
        }
        .buttonStyle(.plain)
    }
}
