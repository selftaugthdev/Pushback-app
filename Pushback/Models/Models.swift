import Foundation

enum ResponseStyle: String, Codable, CaseIterable {
    case doormat
    case aggressive
    case assertive
}

enum Arena: String, Codable, CaseIterable {
    case family, romantic, workplace, friends, dating
}

struct Tactic: Codable, Identifiable, Hashable {
    let id: String
    let name: String
    let module: String
    let definition: String
    let tell: String

    var isFairPlay: Bool { id.hasPrefix("fair-") }
}

struct ResponseOption: Codable, Hashable {
    let style: ResponseStyle
    let text: String
    let feedback: String
}

struct ScenarioCard: Codable, Identifiable, Hashable {
    let id: String
    let tactic: String
    let arena: Arena
    let difficulty: Int
    let setup: String
    let line: String
    let responses: [ResponseOption]
    let rationale: String
}
