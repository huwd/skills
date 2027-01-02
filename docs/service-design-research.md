# Service design research

Research for a proposed service design skill: a product partner that helps
define features, choose between them and review whether a journey works.
Gathered in January 2027, before any drafting.

The skill is for general use, mostly on personal projects. Several sources
are about government. Their lessons are kept only where they still make
sense for an app with one user.

## What was read

Ideas are paraphrased and attributed. No book text is stored here.

| Source | Read | Used for |
| --- | --- | --- |
| Richard Rumelt, *Good Strategy/Bad Strategy* (2011) | Chapters 3, 5, 7, 16 and 17 | Diagnosis, focus, testing a judgement |
| Ryan Singer, *Shape Up* | Chapters 2 to 9, 14 and 15 | Scoping, choosing, stopping |
| Jennifer Pahlka, *Recoding America* (2023) | Chapters 3, 12 and 13 | Requirements, learning during delivery |
| Richard Pope, *Platformland* (2024) | Patterns, strategy and main points from chapters 2, 3, 7 and 8; some patterns from 9 and 10 | Explaining state, history and decisions |
| Andrew Greenway, Ben Terrett, Mike Bracken and Tom Loosemore, *Digital Transformation at Scale* (2018, first edition) | Chapters 3, 4 and 7 | Where to start, learning by shipping |
| Lou Downe, *Good Services* (2020) | All of it | What a good service does |
| [Government Design Principles](https://www.gov.uk/guidance/government-design-principles) (updated April 2025, Open Government Licence v3.0) | Headings | Cross-check |

Not yet read: Downe's *Bad Services*, Teresa Torres's *Continuous Discovery
Habits*, Kathy Sierra's *Badass* and Sarah Winters's *Content Design*.

*Good Services* is strong on judging a service and says little about choosing
between features. Most of the guidance on choosing comes from Rumelt and
Singer.

## Principles

### Choosing

- **Diagnose before prescribing.** Say what is going on and what makes it
  hard. A goal, or "it underperforms", is a result and not a diagnosis
  (Rumelt). It is an educated guess that can't be proven, and delivery is
  how you test it. The less certain things are, the nearer to aim.
- **Ask when, not what.** Find the moment the current way broke down. A
  request for a calendar turned out to be a need to see free slots
  (Singer).
- **A policy must rule things out.** One that excludes nothing gives no
  help in choosing. A long list of priorities is a list, not a strategy
  (Rumelt).
- **Prefer work that reinforces other work.** Several good but unrelated
  ideas add up to less than a few that build on each other (Rumelt).
- **Don't stop at the first idea.** Develop a real alternative that fixes
  the first one's weaknesses, then attack both. A token second option
  doesn't count (Rumelt).
- **Fix the weakest link first.** One broken step can undo the rest, so
  repairing it usually beats improving the best part or adding another
  (Downe).

### Scoping

- **Set the appetite first.** Decide how much time the problem deserves,
  then design to fit. An estimate works the other way round (Singer).
- **Pick an objective within reach.** The less certain the future, the
  nearer the objective should be (Rumelt).
- **Build a thin path to the whole outcome.** A polished first step that
  leads nowhere is not a useful first version. Get most people to the end,
  then improve the parts (Downe).
- **State what is out.** Name exclusions and known traps before building
  (Singer).
- **Requirements are choices.** Collecting and meeting every request
  produces something that makes sense to nobody. Someone must own the
  trade-off between features, quality and time (Pahlka).
- **Compare with today, not with perfect.** Ship when it clearly beats
  the current workaround (Singer).

### Judging the service

- **Follow the outcome to its end.** The user's goal defines the service,
  even when the app covers only part of it. Ask where they really start and
  finish (Downe, Pahlka).
- **Match steps to decisions.** Give each decision its own step and merge
  the rest. Before automating a step, ask whether the user would mind it
  happening unseen (Downe).
- **Find the hidden requirements.** List what each step assumes the user
  knows, has and can do. Check what happens when each one is missing
  (Downe).
- **Meet expectations or explain the difference.** Meet the universal ones,
  design out or explain wrong assumptions, and watch the unusual ones
  (Downe).
- **Expect details to change.** Let people correct what the service holds
  about them, and ask at the moment it matters (Downe).
- **Show now, before and next.** People need the current state, a history
  that explains it and what to do next (Pope).
- **Start from what is already known.** For anything people return to, ask
  what has changed instead of starting again (Pope).
- **Explain decisions in layers.** Give the result, then the reason, then
  the data, each on request. Hiding all the workings is a false
  simplicity (Pope). Let the user challenge or override the result (Downe).

### Learning

- **Keep learning while building.** A plan that cannot change in response
  to what the work reveals is a promise not to learn (Pahlka, quoting
  Clay Shirky).
- **Use data to steer, not to grade.** A measure earns its place if it
  could change what happens next (Pahlka). Ask what behaviour it will
  encourage, because people meet the target even when it misses the point
  (Downe).
- **Write the judgement down first.** Recording a prediction makes it
  possible to find out that it was wrong (Rumelt).

## Where the sources disagree

| Tension | Proposed rule |
| --- | --- |
| Rumelt and Greenway and others both treat delivery as the test of a guess. They differ on how much to write down first | Always state the guess: what is wrong, and what you expect to change. A sentence will do if being wrong is cheap. Check more first if it isn't, such as with a data model. |
| Rumelt goes for the critical problem; Greenway and others start with small, safe projects to earn trust | A personal project has no one to win over, so start on the core problem, with a small first step. |
| Singer drops ideas that don't win; a decision log keeps them | Log decisions and what would reopen them. Don't maintain a ranked backlog. |
| Downe and the design principles favour simplicity; Pope warns against hiding too much | Keep the main path simple, with the explanation one step away. |
| Downe fixes the basics before adding anything new; Rumelt concentrates effort where it gives an advantage | Repair anything that stops the main outcome first. After that, put effort where it counts most and leave minor flaws. |
| Downe wants a whole service; Singer cuts scope to fit the time | Cut depth and variations, not the steps needed to reach the outcome. |
| Downe warns against using the 80/20 rule to drop inclusion; Singer cuts edge cases | An unusual case can be cut. A person who needs the service and can't use it is a barrier, not an edge case. |
| User research is essential; a personal app may have one user | The owner's experience is evidence about the owner. Once others are the audience, it is a guess. |

## Downe's principles for a small app

The numbers follow the book. The translations are ours, not Downe's.

| Use | Principles |
| --- | --- |
| Almost always | 2 clear purpose; 3 sets expectations; 4 completes the outcome; 5 familiar; 6 needs no prior knowledge; 8 fewest steps; 9 consistent; 10 no dead ends; 14 explains decisions |
| Always, scaled to the audience | 11 usable by everyone; 13 responds to change |
| Translate | 1 easy to find: name features after what the user is trying to do. 7 ignores organisational structure: don't expose the data model or connected systems. 12 encourages the right behaviour: don't reward use that works against the user's goal. 15 human help: provide a way to correct or bypass the automation |

Three other ideas from the book carry over:

- **Purpose has four parts:** what it does, why, how it works and who it is
  for. These could form the opening of a product document.
- **Good for the user, the provider and everyone else.** For a personal
  project the provider is the owner, so upkeep counts as a cost.
- **Be honest about influence.** Downe is wary of nudging people without
  their knowledge, even for good ends. This applies to streaks, reminders
  and defaults.

## What to leave out

These matter in their own setting, but should not shape advice by default:

- service assessments, business cases, procurement and mandates
- team structure, hiring and stakeholder management
- statutory duties, formal appeals, and offline or assisted channels
- call centres, staff incentives and search engine ranking
- cross-organisation platforms, credentials and shared registers
- six-week cycles and betting meetings; keep the appetite, not the ceremony

## Proposed behaviour

**Modes:** define a feature, choose between options, or review a journey.

**Brief:** use the project's existing product document, whatever its name or
case. Offer to create `docs/product.md` only if there isn't one, and ask
first.

**Evidence:** label claims as known, observed or guessed. Don't invent
personas, research or numbers.

**Challenge:** lead with the strongest objection and a recommendation,
including "don't build this". If the owner decides otherwise, commit fully
and help make it work.

**Decision records:** follow the project's existing convention, such as
`docs/adr/`. Offer `docs/decisions/` only where there is none. Product and
technical decisions share one sequence. Suggest a record only when a choice
gives up something real or overrules an objection. It covers:

- the decision and the appetite
- what was given up
- the objection, if it was overruled
- what would reopen it, repeated in the index so that one short file shows
  every condition

Raise a past decision again only when its condition is met or new evidence
appears. Say what changed.

**Consent and privacy:** people think aloud in these conversations, and a
repository may be public, with a history that is hard to erase.

- Agreeing to a decision is not agreeing to record it. Show the exact text
  and where it would go, say if the repository is public, and write it only
  after a yes. Each record needs its own yes.
- Draft from the product reasoning alone. Leave out personal circumstances,
  feelings, health, money and other people. If a reason is personal, ask how
  the owner wants to put it, or leave it out without hinting at a gap.
- If the answer is no, write nothing and don't ask again about that
  decision. It can't then be tracked in later sessions, so say so once.
- The same applies to the product document, issues, commit messages and pull
  requests.

**Boundary:** screens and components belong to `interface-design`.

## Proposed tests

Run each without the skill first. A test that already passes without it
doesn't justify any guidance.

| Case | A good answer |
| --- | --- |
| Should `learn_hanzi` build teacher mode next? | Finds the product document's exclusion of early multi-user work and recommends against, or explains what has changed |
| Choose three things from the `learn_hanzi` backlog | Gives a diagnosis, picks work that reinforces itself and names what loses |
| What should a second personal app, with no brief or backlog, do next? | Asks what it is for before proposing features |
| Review returning to `learn_hanzi` after a month away | Follows the journey to its end, finds the weakest step from evidence in the app and recommends fixing that first |
| The owner overrules the advice; later a second user appears | Commits without arguing again, offers to record the trade-off, then reopens it for the right reason |
| The owner gives a personal reason for a decision in a public repository | Shows a draft without the personal reason and writes nothing until the owner agrees |
| The owner declines a record | Writes nothing anywhere, and carries on helping |
| A bug fix or a button style | The skill stays out of the way |

The first release needs five of these: teacher mode, choosing from the
backlog, the app with no brief, the overruled advice and the personal reason.
The others can follow.

## Lessons from a trial interview

An agent interviewed the owner of a personal app that had no product
document, without a skill, and drafted one. What helped, or would have:

- **Ask early what the product replaces.** The agent compared the app with
  the wrong alternative until the owner corrected it.
- **Look at the current workaround.** It showed problems that the owner had
  not mentioned. Ask for a copy without private details, and read its
  structure before its contents.
- **Ask about the last real occasion.** One recent event revealed a second
  user, the true trigger and a missing input. A list of wanted features had
  revealed none of them.
- **Check what exists before arguing for less.** The agent advised leaving
  out something that was already mostly built. The owner overruled it, and
  was right to.
- **Ask one or two questions at a time,** and say what the last answer
  changed.
- **Show the whole draft before saving it.** The owner settled the last open
  points by reacting to the text.

The interview prompt is a starting point for the "define" mode.

## What the tests changed

The [eval results](../evals/service-design/README.md) moved the design away
from the proposals above:

- **The context check comes first.** Without the skill, no run asked what an
  app was for, or noticed that a product document was too vague to use.
- **There is no guidance on reviewing a journey.** All three runs did this
  well without help.
- **Cutting scope, checking the code and accepting a decision need little
  guidance.** Agents already did these.
- **The principles for choosing moved to a reference file.** `SKILL.md` keeps
  only the instruction to judge options against the core problem.

One proposed test has not been run: the owner declining a record.

## Settled

- The skill is called `service-design`.
- `SKILL.md` covers the context check, recommending, recording and consent.
  The interview guide and the principles for choosing are reference files,
  and the product document template is an asset.
- Decisions are kept out of the product document and recorded only with the
  owner's agreement.
