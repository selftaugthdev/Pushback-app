# Content Schema

Single source of truth for the iOS app AND the Remotion TikTok pipeline. One card = one in-app drill screen = one renderable quiz video.

## tactics.json

Array of tactic objects:

```json
{
  "id": "guilt-trip-martyr",          // kebab-case, stable, referenced by cards
  "name": "The Martyr Move",          // display name in the Codex
  "module": "guilt-obligation",       // module grouping
  "definition": "One-sentence plain-language definition shown in the Codex.",
  "tell": "The observable signature that helps users spot it in the wild."
}
```

Tactic ids starting with `fair-` are **false positives**: reasonable behavior that pattern-matches to manipulation but isn't. Cards using them teach discernment; the Codex groups them under "Fair Play."

## Cards (content/cards/*.json)

Array of card objects:

```json
{
  "id": "gt-001",                     // module-prefix + number, stable
  "tactic": "guilt-trip-martyr",      // must exist in tactics.json
  "arena": "family",                  // family | romantic | workplace | friends | dating
  "difficulty": 1,                    // 1 blatant · 2 subtle · 3 hard-to-call
  "setup": "One or two sentences of context. Second person, present tense.",
  "line": "The exact thing the other person says, in quotes-worthy speech.",
  "responses": [
    {
      "style": "doormat",             // exactly one of each style per card; UI shuffles
      "text": "What you'd say.",
      "feedback": "One sentence: what this response costs you."
    },
    { "style": "aggressive", "text": "…", "feedback": "…" },
    { "style": "assertive",  "text": "…", "feedback": "…" }
  ],
  "rationale": "≤60 words. Why the assertive answer protects the boundary, and what the tactic was doing. Plain language, no jargon without a gloss."
}
```

## Writing rules

- Assertive ≠ comeback/zinger. It's calm, specific, holds the boundary, doesn't attack character.
- Doormat options must be *tempting* (polite, conflict-avoiding), not strawmen. Aggressive options must be *satisfying* (what you wish you'd said), not cartoonish.
- Difficulty 3 cards should make a reasonable person hesitate. On `fair-*` cards the "assertive" answer accepts/engages the reasonable behavior gracefully.
- Never coach confrontation of a physically dangerous person; those situations route to the safety pathway, not a card.
