# Pushback — Product Plan (v1, July 2026)

Name: **Pushback** — confirmed free in App Store Connect, July 2026. Display name direction: "Pushback: Assertive Comebacks". Positioning line: **"Verbal self-defense training."**

## Thesis

Duolingo-style scenario drills for recognizing manipulation and responding assertively. Existing "dark psychology" apps are static content dumps; the assertive-comebacks angle has zero app competition; TikTok demand for the topic is proven. Honest content shape: a **3–5 week core curriculum + open-ended practice**, not a multi-year daily habit. Monetization and content volume are sized to that reality.

## Audience split (drives onboarding + funnel)

- **Entertainment/curiosity crowd** (TikTok dark-psych viewers): installs, churns. Fills top of funnel.
- **Painkiller customer** (currently dealing with a guilt-tripping parent / gaslighting partner / undermining boss): pays. Onboarding must identify them ("what's happening in your life right now?") and the paywall pitch speaks to them.

## Core loop

**Onboarding:** 8–10 question quiz → "Conflict Response Profile" (The Appeaser / The Volcano / The Ghost / The Anchor = goal state). Personalizes module order, creates shareable artifact, sets up paywall ("your plan to become The Anchor"). One free 5-card drill *before* the paywall.

**Daily drill (3–5 min):** each card has two beats —
1. **Name it** — which tactic is this? (or "none — this is fair")
2. **Answer it** — pick doormat / aggressive / assertive response → rationale explaining why + what each wrong option costs.

**Progression:** XP, streak, **Tactic Codex** (collectible reference that fills in as tactics are encountered — the competitors' entire product as our side feature). Spaced repetition on *tactics* (mastery decays over days), not cards. Difficulty ladder per tactic: blatant → subtle → mixed-with-reasonable-behavior.

**Don't fight the binge:** no day-gating. Night-after-a-fight users will do 40 cards; let them. Streaks + decay are the week-2 mechanic.

## Content targets (MVP)

- ~20–25 tactics, ~300–350 cards, 3 difficulty tiers
- Modules: Foundations; Gaslighting; Guilt-tripping & obligation; DARVO & blame-reversal; Love bombing & fast intimacy; Passive aggression; Silent treatment & stonewalling; Triangulation; **"Is this actually manipulation?"** (false-positive module — credibility signature, placed mid-curriculum)
- Arena remixes (same tactics, new scripts): Workplace, Family, Romantic, Friends
- LLM-drafted, human-edited. ~2–3 weeks of content work.

## Safety (hard launch requirement)

Screening question in onboarding + persistent "if you're in danger, comebacks aren't the tool — resources" pathway. Distinguish rude-coworker scenarios from abuse. Ethics + App Store review insurance.

## Monetization (RevenueCat)

Hard paywall after profile reveal. **Weekly ~€4.99 / annual €29.99–34.99 / lifetime €49.99–59.99, lifetime featured prominently** (honest about finite curriculum; converts subscription-haters). Free tier: onboarding + profile + first module + 1 daily drill. Subscription's recurring-value anchor is the v1.1 sparring mode; consider lifetime-forward at launch, shift subscription-forward when sparring ships.

## Content-to-app funnel

Card JSON renders BOTH the in-app card and a Remotion quiz-format TikTok (hook → 3 options → reveal → rationale → CTA). ElevenLabs voices the manipulative line. Two content lanes: quiz-reveal (entertainment, volume) and empathetic "how to respond when…" (painkiller, revenue) — track install→trial→paid per lane. Mine TikTok comments for real quoted lines → new cards. Onboarding profile quiz is its own video format.

## MVP scope (4–6 weeks)

**In:** onboarding quiz → profile → paywall; 6–8 modules / ~300 cards; streak/XP/Codex; spaced repetition; safety layer; RevenueCat + Firebase analytics; bundled JSON, **no backend**.

**v1.1 fast-follow (only if funnel validates):** AI sparring mode — LLM plays a specific antagonist (guilt-tripping mother, credit-stealing manager), user responds, gets scored + coached. The differentiator and subscription anchor; needs cost modeling + prompt-safety work, don't rush it into launch.

**Not in MVP:** journaling/incident log, community submissions, voice mode, Android, notifications beyond streak reminder.

## Kill criteria (decided up front)

If ~4 weeks of normal TikTok cadence post-launch produces install→paid materially below the wellness app benchmark (the right comparable), the "this audience pays to practice" thesis is wrong — move on, don't add content.

## Known risks

- **Content ceiling** → sized curriculum honestly; sparring mode is the depth axis.
- **"Correct answer" disputes → 1-star reviews** → excellent rationales; "most protective of your boundary" framing; false-positive cards.
- **Trivially copyable** → moat is funnel + shipping speed + sparring mode; assume clones within 6 months of visible success.
- **ASO naming tension** → neutral brand name; subtitle carries "assertiveness / manipulation"; keyword field carries "dark psychology, gaslighting, narcissist." Never "Dark Psychology" as visible app name.
