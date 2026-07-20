# Spot That Fallacy!

A fast, game-like quiz app that trains people to recognize — and refuse to be fooled by — bad arguments.

## Objective

Everything in this app serves three goals, in this order:

1. **Introduce people to logical fallacies and teach them to spot the pattern.** Most players have never been given the vocabulary for "that's a straw man" or "that's appeal to authority" — the app's first job is naming the pattern so it becomes visible.
2. **Make spotting fallacies genuinely fun.** Timed rounds, streaks, color/sound/animation feedback — the loop has to survive on its own merits as a game, not just as a lesson with a scoreboard bolted on.
3. **Build critical thinking that transfers — including the ability to push back.** The end state isn't "call everything a fallacy." It's recognizing a bad argument *and* being able to say why it fails, plus recognizing when an argument that sounds fallacious is actually sound.

Goal 3 is the one most competitor apps skip, and it's the one this app is built around.

## How the app pursues each goal

### 1. Introduction — the weakened-dose model
Every fallacy is taught through **inoculation theory** (the same model behind Cranky Uncle and Bad News): players first meet a fallacy in a cartoonish, impossible-to-miss form, then a typical everyday version, then a real-world sourced example (an ad, a speech, a headline), and finally a near-miss that *isn't* actually fallacious. Mastery only counts once a player handles both the real-world case and the near-miss — getting the cartoon version right proves nothing on its own.

The **Fallacy-Dex** (LEARN tab) is the direct-teaching complement to that in-game ladder: 21 entries, each with a plain-language definition, the actual tell to watch for, a weakened-dose example, and a link to the broader theory — browsable and searchable independent of the quiz flow.

### 2. Fun — the game loop
Kahoot-style rounds: a prompt, a 15-second countdown, four color/shape-coded answers, immediate green/red feedback with a bounce or shake animation, a score that rewards speed, and a streak counter that resets on a miss. The goal is a game a player opens by habit, not a study tool they open by obligation.

### 3. Critical thinking and refutation — the fallacy-fallacy safeguard
About 1 in 5 questions is a deliberate trap: an argument that *sounds* fallacious but is actually valid — sourced, relevant expert consensus, a real causal chain with evidence, a fair analogy. Missing these teaches the opposite failure mode from missing a real fallacy: indiscriminate skepticism (itself a reasoning error, sometimes called "the fallacy fallacy"). Every Fallacy-Dex entry also carries a **"Not a fallacy when…"** section for exactly this reason — the pattern and its legitimate look-alike are taught side by side, not the pattern alone.

The **why** and **theory** shown after every answer are what turn recognition into something a player can actually use in an argument: not just "that's a straw man" but *why* it fails and what the honest version of the argument would look like — the beginning of being able to refute it out loud, not just flag it silently.

## What's built today vs. what refutation still needs

Today the app trains recognition deeply (goals 1 and 2 are fully realized) and gives players the *reasoning* behind each call (the "why"/"theory" text, the dex's "how to spot it," and the fallacy-fallacy traps) — which is real progress on goal 3, but it's still recognition-plus-explanation, not active construction. A player can identify a straw man and read why it fails; they can't yet build a counter-argument in the app and have it evaluated.

Closing that gap is the PRD's **Argument Lab** (construction mode, roadmap V2): a player is given a claim, builds a supporting argument using the Toulmin model (claim → grounds → warrant), and the app checks whether the structure holds and flags any fallacies they introduced themselves. That's the feature that turns "I can spot it" into "I can build an argument that doesn't commit it" — the fullest version of goal 3 — and it's the natural next milestone once the recognition loop (this build) is solid.

## App structure

| Tab | Screen | Role |
|---|---|---|
| **PLAY** | Home | Category tiles (Everyday conversations, Debates and arguments, Public speeches and news, Ads and marketing), per-category best score/accuracy |
| | Quiz | The core timed loop — prompt, timer, 2×2 answers, reveal panel with why/theory/source |
| | Round summary | Score, streak, accuracy, review-your-misses |
| **LEARN** | Fallacy-Dex | Searchable, track-grouped list of all 21 fallacies |
| | Fallacy detail | Definition, how to spot it, example, not-a-fallacy-when, theory, drill button |
| | Practice drill | Untimed, no-score version of the quiz scoped to one fallacy |

## Content honesty (public speeches & news)

Real-world examples are balanced across the political spectrum and eras, quoted under ~15 words or paraphrased, and every one links to its original source so a player can verify it rather than take the app's word for it — the same trust-building discipline used by inoculation-based media literacy tools like Cranky Uncle.
