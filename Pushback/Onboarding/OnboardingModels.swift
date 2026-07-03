import Foundation

enum ConflictProfile: String, Codable, CaseIterable {
    case appeaser, volcano, ghost, anchor

    var displayName: String {
        switch self {
        case .appeaser: "The Appeaser"
        case .volcano: "The Volcano"
        case .ghost: "The Ghost"
        case .anchor: "The Anchor"
        }
    }

    var symbol: String {
        switch self {
        case .appeaser: "🕊️"
        case .volcano: "🌋"
        case .ghost: "👻"
        case .anchor: "⚓"
        }
    }

    var tagline: String {
        switch self {
        case .appeaser: "You keep the peace — by paying for it."
        case .volcano: "You defend yourself. Then the anger takes over the case."
        case .ghost: "You dodge the fight — and carry it home instead."
        case .anchor: "You hold steady. Now let's make it pressure-proof."
        }
    }

    var diagnosis: String {
        switch self {
        case .appeaser:
            "When conflict hits, you smooth it over: you agree, apologize, cancel your plans. It feels like kindness, but it's usually fear wearing kindness's clothes — and the people who push know it works on you."
        case .volcano:
            "You don't freeze — you fire. The problem is that once you erupt, the room stops hearing your point and starts watching your temperature. You end up apologizing for the delivery of a complaint that was justified."
        case .ghost:
            "You leave the room, go quiet, or change the subject. The confrontation never happens — but it doesn't disappear. It follows you home and replays at 2 AM, with all the lines you didn't say."
        case .anchor:
            "You can usually name what's happening and respond without folding or exploding. Your growth edge is consistency: staying anchored when it's someone with real leverage over you — a parent, a boss, a partner."
        }
    }

    var cost: String {
        switch self {
        case .appeaser:
            "Every 'yes' that should have been a 'no' teaches people the exact price of pushing you. The resentment doesn't vanish — it compounds."
        case .volcano:
            "People remember the explosion, not the provocation. You keep handing the other side the only evidence they need."
        case .ghost:
            "Avoided conversations don't resolve — they accumulate. The distance you create to stay safe slowly becomes the relationship."
        case .anchor:
            "Under enough pressure, even anchors drag. The tactics that still get you are the subtle ones — the ones dressed as love or concern."
        }
    }
}

struct ChoiceOption: Identifiable, Hashable {
    let id: String
    let emoji: String
    let label: String
}

struct ScenarioAnswer: Identifiable, Hashable {
    var id: String { text }
    let text: String
    let profile: ConflictProfile
}

struct ScenarioQuestion: Identifiable {
    let id: Int
    let setup: String
    let line: String
    let answers: [ScenarioAnswer]
}

enum OnboardingCopy {
    static let goalQuestion = "What brought you here?"
    static let goalOptions: [ChoiceOption] = [
        .init(id: "family", emoji: "😤", label: "Handling a difficult family member"),
        .init(id: "work", emoji: "🏢", label: "Being a pushover at work"),
        .init(id: "partner", emoji: "💔", label: "A manipulative partner or ex"),
        .init(id: "saying-no", emoji: "🙅", label: "I can't say no to people"),
        .init(id: "rumination", emoji: "🌙", label: "Replaying arguments at night"),
        .init(id: "curious", emoji: "🧠", label: "Curious how manipulation works"),
    ]

    static let arenaQuestion = "Where does it happen most?"
    static let arenaOptions: [ChoiceOption] = [
        .init(id: "family", emoji: "👨‍👩‍👧", label: "Family"),
        .init(id: "workplace", emoji: "💼", label: "Work"),
        .init(id: "romantic", emoji: "❤️", label: "Partner or dating"),
        .init(id: "friends", emoji: "👥", label: "Friends"),
    ]

    static let painsQuestion = "What happens in the moment?"
    static let painsSubtitle = "Pick everything that feels familiar."
    static let painOptions: [ChoiceOption] = [
        .init(id: "freeze", emoji: "🧊", label: "I freeze and go blank"),
        .init(id: "cave", emoji: "✅", label: "I say yes, then regret it for days"),
        .init(id: "explode", emoji: "🌋", label: "I explode, then feel guilty"),
        .init(id: "late-reply", emoji: "⏰", label: "The perfect reply shows up 3 hours late"),
        .init(id: "apologize", emoji: "🙏", label: "I apologize when it's not my fault"),
        .init(id: "avoid", emoji: "🚪", label: "I avoid the person for days"),
    ]

    static let quiz: [ScenarioQuestion] = [
        .init(
            id: 0,
            setup: "You told your mom you can't host her birthday this year. She sighs:",
            line: "“Fine. I'll just spend my birthday alone, then.”",
            answers: [
                .init(text: "Cancel my plans. Her birthday matters more than my week anyway.", profile: .appeaser),
                .init(text: "Snap back: “Seriously? The guilt trip? Every single time!”", profile: .volcano),
                .init(text: "Mumble something and find a reason to get off the phone.", profile: .ghost),
                .init(text: "“I hear you're disappointed. I still can't host — let's plan the weekend after.”", profile: .anchor),
            ]
        ),
        .init(
            id: 1,
            setup: "In the team meeting, a colleague presents your idea as his own. Everyone nods along.",
            line: "“…so that's the approach I've been developing for us.”",
            answers: [
                .init(text: "Say nothing in the room. Vent about it tonight.", profile: .ghost),
                .init(text: "Cut in: “That's MY idea and everyone in this room knows it.”", profile: .volcano),
                .init(text: "Decide it doesn't matter who gets the credit, as long as it ships.", profile: .appeaser),
                .init(text: "“Glad you like it — happy to walk everyone through it, since I drafted the plan.”", profile: .anchor),
            ]
        ),
        .init(
            id: 2,
            setup: "You tell your partner something they said at dinner hurt you. They roll their eyes:",
            line: "“Wow, you're so sensitive. It was obviously a joke.”",
            answers: [
                .init(text: "Apologize for making the evening weird.", profile: .appeaser),
                .init(text: "Drop it — and go quiet for the rest of the night.", profile: .ghost),
                .init(text: "“I'M sensitive? You're unbelievable, you know that?”", profile: .volcano),
                .init(text: "“Maybe. It still hurt, and I'd like to actually talk about it.”", profile: .anchor),
            ]
        ),
        .init(
            id: 3,
            setup: "A friend asks to borrow money — again. This month, you genuinely can't afford it.",
            line: "“Come on, you know I'm good for it. It's just till Friday.”",
            answers: [
                .init(text: "Lend it anyway. Stress about my own rent quietly.", profile: .appeaser),
                .init(text: "Leave them on read and hope it blows over.", profile: .ghost),
                .init(text: "“You've got some nerve — you still owe me from LAST time.”", profile: .volcano),
                .init(text: "“I can't lend money anymore. Happy to help you figure something else out.”", profile: .anchor),
            ]
        ),
    ]
}
