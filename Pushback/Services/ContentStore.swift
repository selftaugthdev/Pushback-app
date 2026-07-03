import Foundation
import Observation

@Observable
final class ContentStore {
    private(set) var tactics: [Tactic] = []
    private(set) var cards: [ScenarioCard] = []

    init() {
        tactics = Self.load("tactics")
        cards = Self.load("seed")
    }

    func tactic(for card: ScenarioCard) -> Tactic? {
        tactics.first { $0.id == card.tactic }
    }

    func drill(count: Int = 8) -> [ScenarioCard] {
        Array(cards.shuffled().prefix(count))
    }

    private static func load<T: Decodable>(_ resource: String) -> [T] {
        guard let url = Bundle.main.url(forResource: resource, withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([T].self, from: data) else {
            assertionFailure("Failed to load \(resource).json from bundle")
            return []
        }
        return decoded
    }
}
