# Pushback — Assertiveness / Verbal Self-Defense Trainer

Gamified iOS app that teaches users to recognize manipulation tactics (gaslighting, guilt-tripping, DARVO, …) and practice assertive responses through scenario-card drills. Defensive/empowering framing ("verbal self-defense"), never "learn to manipulate."

**Name: "Pushback"** — confirmed free in App Store Connect (July 2026). Display name direction: "Pushback: Assertive Comebacks". Bundle id prefix: `com.thierrydebelder`.

## Project layout

- `docs/PRODUCT_PLAN.md` — full product strategy, MVP scope, monetization, kill criteria. Read before making product decisions.
- `content/` — single source of truth for all learning content, as JSON. Consumed by BOTH the iOS app (bundled resources) and the Remotion TikTok pipeline (same card renders as a quiz video). Never let the two diverge from this source.
  - `content/SCHEMA.md` — card + tactic schema documentation
  - `content/tactics.json` — tactic taxonomy (the "Codex")
  - `content/cards/*.json` — scenario cards
- `Pushback/` — SwiftUI app source (iOS 17+)
- `project.yml` — XcodeGen spec. The `.xcodeproj` is generated, not committed.

## Commands

```sh
xcodegen                      # regenerate Pushback.xcodeproj after adding files (brew install xcodegen)
xcodebuild -project Pushback.xcodeproj -scheme Pushback -destination 'platform=iOS Simulator,name=iPhone 17' build
python3 -m json.tool content/cards/seed.json > /dev/null   # validate content JSON
```

## Content rules

- Every card needs exactly 3 responses: one `doormat`, one `aggressive`, one `assertive` (UI shuffles them).
- Assertive answers are framed as "most protective of your boundary," never as the single morally correct move. Rationales must explain *why*, in plain language, ~60 words max.
- Include false-positive cards (tactic ids starting `fair-`): situations that are NOT manipulation. These are a deliberate credibility feature — keep them in every module mix.
- No content that coaches confronting a physically dangerous person. Safety pathway (crisis resources) is a hard product requirement before launch.

## Stack decisions

- SwiftUI, iOS 17+, no backend for v1 (content bundled, Firebase analytics only)
- RevenueCat for subscriptions (weekly / annual / lifetime)
- AI sparring mode is v1.1, NOT in MVP scope
