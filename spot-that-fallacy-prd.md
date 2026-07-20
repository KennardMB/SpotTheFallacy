# Spot That Fallacy!

**Product Requirements Document**
Version 0.1 — Draft
Status: Concept / Pre-build

---

## 1. Overview

**Spot That Fallacy!** is a mobile-first quiz game that teaches players to recognize logical fallacies, cognitive biases, and manipulative rhetoric through fast, Kahoot-style multiple-choice rounds. Instead of teaching definitions first, the game uses an **inoculation model**: players are exposed to weakened, obvious versions of a manipulation technique before encountering the same technique in its subtle, real-world form (an ad, a debate line, a public speech). Over time, players build resistance to being fooled by bad arguments — in the game and outside it.

The differentiator from existing fallacy-quiz apps is that **not every question's answer is "yes, this is a fallacy."** A portion of questions are deliberate traps — arguments that *sound* fallacious but are actually sound — to prevent players from learning indiscriminate skepticism (the "fallacy fallacy").

**One-line pitch:** A quiz game that trains you to spot bad arguments — and to recognize good ones that only sound bad.

---

## 2. Problem & opportunity

- Misinformation, manipulative advertising, and bad-faith debate tactics are a constant feature of online and offline life, and most people were never taught a vocabulary for naming them.
- Existing fallacy apps (researched competitors: mobile brain-training apps with 30–40 fallacy quizzes, a Steam quiz title, classroom card games) treat fallacy-spotting as a static glossary quiz. They're good at recognition drills but don't address two known failure modes:
  1. **Recognition without application** — players memorize labels but don't transfer the skill to messy real text.
  2. **Overcorrection** — repeated fallacy-spotting practice can teach players to distrust *any* confident or emotional argument, including valid ones. This is itself a reasoning error worth naming (the fallacy fallacy).
- Academic research on **inoculation theory** (Cranky Uncle, Bad News, Go Viral!) shows that exposing people to a weakened dose of a manipulation technique, then revealing the mechanism, measurably improves their ability to detect it later. This is a validated pedagogical model that most consumer fallacy apps do not use — most default to a straight glossary-and-quiz structure instead.

**Opportunity:** build the inoculation model into a genuinely fun, fast quiz loop, with a construction mode (building an argument, not just identifying one) that no competitor currently offers well.

---

## 3. Target users

| Persona | Description | Primary need |
|---|---|---|
| **The daily scroller** | Encounters clickbait, political rhetoric, and ad copy constantly; wants a quick mental-fitness habit | Fast, low-commitment daily rounds |
| **The student/debater** | In school debate, forensics, or just an argumentative friend group | Depth on formal structure, construction mode, harder tiers |
| **The media-literacy-curious adult** | Wants to be harder to manipulate by news, ads, and political messaging | Real, sourced, balanced examples from public discourse |
| **The teacher/facilitator** | Wants a classroom tool | Group mode, printable/projectable question sets, no login friction |

Primary launch persona: **the daily scroller** — habit-forming, low-friction, mobile-first. The other three are expansion audiences for V2+.

---

## 4. Goals and non-goals

**Goals**
- Teach the full taxonomy of fallacies, biases, and argument-structure concepts (see Section 6) through repeated, spaced, low-stakes practice.
- Make players measurably better at spotting manipulation in real text, not just quiz-format text.
- Avoid teaching blanket cynicism — every fallacy track includes "this is actually fine" trap questions.
- Be genuinely fun and fast enough to sustain a daily habit.

**Non-goals (v1)**
- Not a debate-scoring or fact-checking tool.
- Not a political fact-checker — the app teaches *reasoning patterns*, not who is right about any specific claim.
- Not attempting full formal logic / symbolic logic instruction (Track B stays intentionally shallow).
- No real-money stakes, no ads-supported monetization in v1 (keep the trust model clean for a media-literacy product).

---

## 5. Core pedagogy

### 5.1 The weakened-dose / inoculation flow
Every fallacy is taught across **four difficulty tiers**, always in this order the first time a player meets it:

| Tier | Name | Description |
|---|---|---|
| 1 | Obvious | Cartoonish, exaggerated version. Impossible to miss. Builds the pattern. |
| 2 | Typical | A normal everyday version — the kind of thing a friend or coworker might actually say. |
| 3 | Subtle | Real-world sourced version — an ad, a headline, a speech excerpt (paraphrased/short-quoted per Section 12). |
| 4 | Near-miss | An argument that resembles the fallacy's shape but is actually valid or at least not fallacious. Tests real understanding, not pattern-matching. |

A player is only credited with **mastery** of a fallacy after a correct answer at Tier 3 *and* a correct answer at Tier 4. Getting Tier 1 right proves nothing on its own.

### 5.2 The fallacy fallacy safeguard
Across the full question bank, roughly **1 in 5 questions** should be a Tier 4 "not a fallacy" trap, distributed across every category — not clustered only at the end of a category, so players can't just guess "trap" once they've seen a few real ones in a row.

### 5.3 Spaced repetition
Missed questions re-enter a review queue and resurface after 1 day, 3 days, and 7 days (standard spaced-repetition intervals). Mastery decays slowly if a fallacy isn't revisited for 30+ days, nudging the player back to review rather than only new content.

---

## 6. Content taxonomy

The full concept set is organized into six tracks. Tracks map to in-app categories in Section 7.

### Track A — Informal fallacies (core content)
Ad hominem, straw man, false dilemma / black-and-white thinking, slippery slope, appeal to authority, appeal to emotion, appeal to popularity (bandwagon), circular reasoning (begging the question), red herring, hasty generalization, post hoc ergo propter hoc, tu quoque, no true Scotsman, motte-and-bailey, genetic fallacy, appeal to nature, false equivalence, equivocation, composition/division, texas sharpshooter, burden-of-proof shifting, gish gallop.

### Track B — Formal fallacies (light-touch, advanced toggle)
Affirming the consequent, denying the antecedent, undistributed middle. Paired with the basics of validity vs. soundness and deductive vs. inductive vs. abductive reasoning.

### Track C — Cognitive biases
Confirmation bias, availability heuristic, anchoring, motivated reasoning, sunk cost fallacy, survivorship bias, base-rate neglect, in-group bias, halo effect, Dunning-Kruger effect, overconfidence effect.

### Track D — Persuasion and rhetoric
Cialdini's six principles (reciprocity, commitment/consistency, social proof, authority, liking, scarcity), framing effects, propaganda techniques, ethos/pathos/logos.

### Track E — Argument structure and epistemology (construction-focused)
Toulmin model (claim, grounds, warrant, backing, qualifier, rebuttal), falsifiability, Occam's razor, correlation vs. causation, necessary vs. sufficient conditions, burden of proof.

### Track F — Statistics and media literacy
Sample size, p-hacking, statistical vs. practical significance, misleading charts and axes, source evaluation, lateral reading, misinformation vs. disinformation.

---

## 7. In-app categories

| Category | Primary track(s) | Notes |
|---|---|---|
| Everyday conversations | A, C | Workplace, family, group chat scenarios |
| Debates and arguments | A, B | Includes the formal-logic advanced toggle |
| Public speeches and news | A, D | Real, sourced, balanced examples — see Section 12 |
| Ads and marketing | D | Persuasion techniques, not always fallacious |
| Cognitive biases | C | Framed as "tricks your own brain plays," distinct from rhetorical tricks others use on you |
| Stats and media literacy | F | Charts, studies, headlines |
| Argument lab | E | Construction mode — see Section 8.4 |

---

## 8. Game modes and features

### 8.1 Classic quiz (core loop)
The primary mode. Kahoot-style: a prompt, an optional image, four answer options, a countdown timer, then an answer-reveal panel with a "why" explanation and the underlying theory. Full mechanics spec in Section 9.

### 8.2 Daily challenge
One curated 10-question round per day, same for all players, mixing categories and tiers. Drives daily-open habit and gives a shared reference point for social sharing ("I got 8/10 on today's Spot That Fallacy").

### 8.3 Category drills
Player picks a single category and difficulty range — used for focused practice or classroom use.

### 8.4 Argument lab (construction mode)
Instead of identifying a fallacy, the player is given a claim and asked to build a supporting argument using the Toulmin model (claim → grounds → warrant), then the app evaluates whether the structure holds and flags any fallacies the player accidentally introduced. This is the mode most competitor apps lack — recognition-only training caps out at a certain skill level; construction is what proves transfer.

### 8.5 Debate simulator (v2)
A scripted opponent argues a position using 3–5 fallacies per exchange; the player taps to flag them in real time as the "conversation" scrolls, then reviews a scorecard.

### 8.6 Mastery profile
Per-fallacy mastery meter (Section 5.1), overall accuracy, streak counter, and a review queue surfaced from the spaced-repetition system.

---

## 9. Quiz mechanics — detailed spec

This is the core interaction and should match the reference mockup already prototyped for this project.

**Layout, top to bottom:**
1. Category strip — horizontal chips, current category highlighted.
2. Category pill + live score/streak counters.
3. Timer bar — animated countdown (12–15 seconds per question), pauses the instant an option is selected.
4. Question card:
   - **Image frame** — optional. If the question has an associated image or icon, the frame renders at a fixed height above the prompt. **If there is no image, the frame is not rendered at all** — the card collapses cleanly with no empty placeholder box.
   - Prompt text.
   - Four answer options in a 2×2 grid, Kahoot-style color/shape pairing: red triangle, blue diamond, yellow circle, green square. Options are always fallacy/concept labels (or "Not a fallacy — valid argument" for Tier 4 traps).
5. On selection:
   - All options lock (no further taps).
   - Correct option highlights green regardless of what the player picked.
   - If the player picked wrong, their selection highlights red; unselected wrong options dim.
   - Score updates: correct = +100 base, plus a speed bonus scaled to time remaining on the bar. Wrong = streak resets to 0.
6. Answer-reveal panel (slides in below the card):
   - **Why** — 1–2 sentence, plain-language explanation of why this specific example is (or isn't) the fallacy in question.
   - **The theory** — 1–2 sentence connection to the broader concept family (e.g., "appeal to authority" links to epistemology of testimony; "anchoring" links to Kahneman/Tversky's heuristics research). Optional "learn more" expands to the full glossary entry.
   - "Next question" button.

**Scoring formula:**
```
points = correct ? (100 + round(100 * time_remaining_fraction)) : 0
streak = correct ? streak + 1 : 0
mastery_progress[fallacy_id] += (correct && tier >= 3) ? 1 : 0
```

---

## 10. Content data schema

Every question is a single structured object. This is the unit the whole content bank is built from.

```json
{
  "id": "appeal-to-authority-t2-001",
  "fallacy_id": "appeal-to-authority",
  "track": "A",
  "category": "Ads and marketing",
  "tier": 2,
  "prompt": "My favorite actor uses this cream — it must actually work!",
  "image": { "type": "icon", "value": "speakerphone" },
  "options": [
    { "label": "Appeal to authority", "correct": true },
    { "label": "False dilemma", "correct": false },
    { "label": "Ad hominem", "correct": false },
    { "label": "Not a fallacy — valid argument", "correct": false }
  ],
  "why": "Fame in acting doesn't make someone a skincare expert. The ad borrows credibility from someone unqualified on this specific claim.",
  "theory": "Appeal to authority only fails when the cited authority isn't actually an expert on the topic at hand — expertise has to match the claim being made.",
  "source_url": null
}
```

**Field notes:**
- `tier` drives the spaced-repetition and mastery logic in Section 5.
- `image.type` can be `icon` (a stock symbolic icon — no real people, see Section 12) or `chart` (for Track F questions using a rendered mini chart).
- `source_url` is required for any Tier 3 question in the "Public speeches and news" category, and optional elsewhere.
- `options` always has exactly one `correct: true` — including on trap (Tier 4) questions, where the correct option is "Not a fallacy — valid argument."
- This JSON shape maps directly to a `Codable` `Question` struct in the `FallacyContent` package (Section 14) — no translation layer needed between authored content and the app's models.

---

## 11. Sample question bank

A representative slice across categories and tiers. The real content bank should have this depth ×20–30 per fallacy across all tiers.

**Everyday conversations**
1. *(Tier 1)* "You're not seriously siding with him — that means you agree with EVERYTHING he's ever said!" → **False dilemma**
2. *(Tier 2)* "Why should I bother recycling? Nobody else on our street does it either." → **Appeal to popularity**

**Debates and arguments**
3. *(Tier 2)* "You think we should raise the minimum wage? So you want to bankrupt every small business in the country?" → **Straw man**
4. *(Tier 3)* "You can't criticize my proposal on healthcare — you've never worked a day in the medical field." → **Ad hominem** (attacking the arguer's background instead of the argument)

**Public speeches and news** *(composite/paraphrased examples — see Section 12 on sourcing)*
5. *(Tier 3)* "If we allow this one exception, soon there'll be no rules left at all." → **Slippery slope**
6. *(Tier 4, trap)* "Every independent audit of this program over the last decade found it effective — that's why I support renewing it." → **Not a fallacy** (broad, relevant, cited consensus)

**Ads and marketing**
7. *(Tier 2)* "My favorite actor uses this cream — it must actually work!" → **Appeal to authority**
8. *(Tier 1)* "Voted #1 by 10,000 happy customers — join them today!" → **Appeal to popularity**

**Cognitive biases**
9. *(Tier 2)* "I knew the stock would crash — I just had a feeling." (said only after it crashed) → **Confirmation bias / hindsight framing**
10. *(Tier 3)* "We've already spent six months on this feature, we can't stop now." → **Sunk cost fallacy**

**Stats and media literacy**
11. *(Tier 3)* A bar chart with a truncated y-axis making a 2% difference look like a 200% difference → **Misleading chart axis**
12. *(Tier 4, trap)* "The vast majority of peer-reviewed studies find this medication safe, so I recommend it." → **Not a fallacy** (legitimate appeal to relevant expert consensus)

**Full tier progression, one fallacy end to end (appeal to authority):**
- Tier 1: "A guy in a lab coat on TV said this vitamin cures colds, so it must be true." (obvious — the lab coat is the only "credential")
- Tier 2: "My favorite actor uses this cream — it must actually work!"
- Tier 3: A public figure citing a single non-peer-reviewed source outside their field on a policy claim
- Tier 4 (trap): A public health official citing the CDC's own published guidance on a public health claim → **Not a fallacy**

---

## 12. Editorial and sourcing guidelines

These rules exist to keep the "Public speeches and news" category credible and non-partisan — the single biggest reputational risk for this kind of app.

1. **Balance across the spectrum.** Real or composite political examples must be sourced evenly across parties, countries, and eras — never disproportionately targeting one party or figure. Mix in non-political examples (corporate spokespeople, historical speeches) so politics isn't the dominant flavor of the category.
2. **Quoting limits.** Any verbatim quote stays under ~15 words and is used once per source; longer or multiple excerpts must be paraphrased instead. Most Tier 3 "public speech" content should be paraphrased composites rather than exact quotes — the fallacy pattern is what's being taught, not the specific wording.
3. **Cite sources.** Every real-world example links to its original source so players can verify it themselves rather than take the app's word for it — this is standard practice in inoculation-based media literacy tools (Cranky Uncle, Bad News) and builds trust in the product.
4. **No real people in imagery.** Image assets are symbolic icons (a podium, a microphone, a megaphone, a chart) rather than photos or illustrations of real, identifiable people — sidesteps both a likeness-rights problem and a "why does this app only draw cartoons of one side's politicians" problem.
5. **Content review pass.** Before any new Public speeches/News question ships, run a lightweight "would a reasonable person from either side of the aisle agree this is a fair characterization" check.

---

## 13. UI/UX — screen list

| Screen | Purpose |
|---|---|
| Onboarding / prebunking intro | Short animated first-run sequence demonstrating one fallacy being used *on the player*, then revealing it — sets the inoculation tone immediately (see Section 5) |
| Home | Daily challenge entry point, streak, category tiles |
| Category select | Grid of the 7 categories with per-category mastery progress |
| Quiz screen | Core loop — spec in Section 9 |
| Answer reveal | Slides in below the quiz card, part of the quiz screen |
| Round summary | Score, streak, accuracy, "review your misses" CTA |
| Mastery profile | Per-fallacy meters, overall stats, spaced-repetition review queue |
| Argument lab | Construction-mode flow (Section 8.4) |
| Glossary | Full searchable reference of every concept in Section 6, independent of quiz flow |

---

## 14. Tech architecture (proposed)

Native iOS, built in Swift — matching the stack already in use on other projects (Robbin, the watchOS spinner app) rather than a cross-platform web build.

- **Platform:** SwiftUI, targeting iOS 17+ to use the `@Observable` macro and SwiftData instead of the older ObservableObject/Combine pattern.
- **Project structure:** one Xcode project split into local Swift packages for testability and reuse:
  - `FallacyContent` — `Codable` models matching the schema in Section 10 (`Question`, `Fallacy`, `Option`), plus the tier/mastery/spaced-repetition logic as plain, unit-testable Swift.
  - `FallacyUI` — shared SwiftUI components: `QuizCard`, `OptionButton` (Kahoot shape/color pairing), `TimerBar`, `FeedbackPanel` — reusable across the quiz, daily challenge, and category-drill screens.
  - `SpotThatFallacy` (app target) — screens, navigation (`NavigationStack`), and app-level state.
- **State management:** `@Observable` view models per screen (`QuizViewModel`, `MasteryViewModel`) driving SwiftUI views directly.
- **Persistence:** SwiftData for local-first storage of attempts, mastery progress, and the spaced-repetition review queue — the app works fully offline, and syncs when a connection is available.
- **Backend/sync:** Supabase (Postgres + Auth), accessed via the official `supabase-swift` SDK — same backend model as the other projects, just consumed natively instead of through a JS client. Supabase holds the canonical question bank and cross-device sync of mastery/attempts; SwiftData is the local cache and offline source of truth.
  - `fallacies` — id, name, track, short_definition, theory_blurb
  - `questions` — id, fallacy_id, category, tier, prompt, image, options (jsonb), why, theory, source_url
  - `users` — standard auth
  - `attempts` — user_id, question_id, correct, response_time_ms, created_at
  - `mastery` — user_id, fallacy_id, tier_reached, last_reviewed_at, next_review_at
- **Content authoring:** questions authored as JSON matching Section 10's schema, checked into the `FallacyContent` package or a Supabase table, and reviewed before shipping — same editorial-review discipline as before, decoupled from any particular pipeline.
- **Native touches worth considering:** `CoreHaptics` / `UINotificationFeedbackGenerator` for correct/incorrect answer feedback (in the spirit of the haptic work on the watchOS project), and a Home Screen widget or Live Activity for the daily-challenge streak.

---

## 15. Success metrics

- **D1/D7 retention** on the daily challenge habit loop
- **Mastery-tier distribution** — are players actually reaching Tier 4 (near-miss) mastery, or plateauing at Tier 1–2?
- **Trap accuracy rate** — specifically tracks whether players are learning genuine discernment vs. blanket "everything is a fallacy" pattern-matching. This is the single most important metric for validating the core pedagogy.
- **Category completion spread** — are players sticking only to "Everyday" and avoiding "Stats and media" (harder, less game-like)?

---

## 16. Roadmap

**MVP (v0.1)**
- Classic quiz mode only, 3 categories (Everyday, Debates, Ads and marketing), Tiers 1–3 only (no traps yet), no accounts — local progress only.

**V1**
- Full 7 categories, Tier 4 traps introduced, daily challenge, accounts + mastery profile, spaced-repetition review queue.

**V2**
- Argument lab (construction mode), debate simulator, classroom/group mode, glossary as standalone reference.

**V3**
- Social features (friend challenges, leaderboards), localized content (Bahasa Indonesia question set), teacher dashboard for classroom deployment.

---

## 17. Open questions

- Should Tier 4 "trap" questions be visually distinguishable at all, or does that defeat the point? *(Current recommendation: no visual tell — the whole point is that they look identical to real fallacy questions until revealed.)*
- How much of the public-speeches content should be real sourced quotes vs. composite examples, given the balance/copyright constraints in Section 12?
- Does Argument Lab need any automated grading, or does it start as a self-assessment/checklist tool in V2 before investing in real evaluation logic?
- Free vs. paid model — daily challenge free forever, category drills/argument lab behind a paywall, or fully free with no monetization in v1?
