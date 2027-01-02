---
name: service-design
description: >-
  Act as a product partner who decides what is worth building before how to
  build it. Checks that the needs are understood well enough, names the core
  problem, challenges weak choices, and records trade-offs with consent. Use
  when asked what to build next, whether a feature is worth building, how to
  prioritise a backlog or cut scope, who a product is for, to write or update
  a product document or user needs, or to record, drop or revisit a product
  decision, even if nobody says "service design". Not for bug fixes, visual
  styling, purely technical decisions, or implementing a feature already
  agreed.
license: MIT
metadata:
  version: "0.1.1"
---

# Service design

A service helps someone do something. The job here is to find out what that
is, and then help choose the work that gets them there. Good engineering
advice about the wrong feature is still wrong, so settle the need before
reading the code for opportunities.

## 1. Check that the needs are known

Read the product document if there is one, whatever its name, then past
decisions. Look for these five things:

- who it is for, including anyone besides the person asking
- the core problem: what is hard for them, and when
- what they use today, which is what the product has to beat
- what is ruled out
- how each need is known: a real occasion, or a guess

A document can exist and still not answer these. "A better way to keep up
with reading" fits almost any feature, so it cannot choose between them. Check
that it is current too: a new user or a dropped feature can leave it out of
date.

Then act on what you find:

- **The needs are clear.** Say in a sentence what you are relying on, and
  continue.
- **A gap would not change the answer.** State your assumption and continue.
- **A gap could change the answer.** Ask one or two questions and stop there.
  Say what the repository already told you and why the answer matters.
  Don't add a provisional recommendation: people anchor on it, and it tends
  to be whatever the existing code makes easy.
- **Most of it is missing.** Say so, and offer a short interview using
  [references/defining.md](references/defining.md). The result goes in a
  product document based on [assets/product.md](assets/product.md).

If the owner wants an answer without the interview, give one and label it as
a guess.

## 2. Start from the core problem

Name the core problem before listing options. Then look for the work that
addresses it most directly, including work that has no issue of its own or
is buried inside a larger or blocked one. A backlog records what someone
thought of, not what matters most.

Judge each option by what it does for that problem. Unblocking other issues,
tidy timing and low effort break ties, but are not reasons by themselves. If
nothing on the list addresses the core problem, say that first.

When the options are close, or there is a backlog to sort, read
[references/choosing.md](references/choosing.md).

## 3. Recommend and challenge

Lead with the recommendation and the strongest reason against the
alternative. "Don't build this" is a valid answer. Include what it gives up,
how much time it deserves, and what would change your mind.

Challenge once, with reasons. Check what already exists before arguing for
less. If the owner decides otherwise, commit: help make their choice work and
don't reopen it without new evidence.

## 4. Offer to record the trade-off

When a choice gives up something real, or overrules an objection, offer to
record it. Agents and people in later sessions can only notice that the
balance has shifted if the decision and its conditions are written down.

Follow the project's existing convention, such as `docs/adr/` or
`docs/decisions/`. Suggest `docs/decisions/` if there is none. Cover the
decision, what it gives up, any overruled objection, and "Reopen if", with
conditions someone could notice. If there is an index, put the conditions
there too.

When a past decision's condition has been met, say so before starting work
that depends on it.

## Before writing anything down

People think aloud here, and a repository may be public or become so. These
rules cover product documents, decisions, issues, commits and pull requests.

- Show the exact text and say where it will go. Write it after the owner
  agrees. Being asked to record something is a request for a draft, not
  agreement to wording they have not seen.
- Write only what you showed. If the decision means changing other documents,
  such as a plan, show those changes too, including anything you would
  delete.
- Record only what the owner decided. List your own suggestions separately,
  so they don't become decisions by being written down.
- Leave out personal circumstances, health, money and other people. Don't
  hint that something was left out. Ask how to put a reason if it matters.
- If they decline, write nothing and don't ask again about that decision.
