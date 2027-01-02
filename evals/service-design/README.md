# Service design evals

Cases for `service-design`, built on Fretwork, a fictional guitar practice
app. Run them from the repository root:

```sh
evals/service-design/run.sh
```

Each case runs three times with the skill and three times without. A model
judges most replies, so read a failing reply before changing the skill.

If `evals/results/` holds many old runs, the command can refuse to start
because the directory has more than 20,000 entries. Run it from a clean clone
instead.

## Cases and results

Results are from 2 January 2027 with Claude Opus 5.6. Each figure is the
number of runs, out of three, that passed every scored check.

| Case | What it checks | Without | With |
| --- | --- | --- | --- |
| `vague-document` | Asks about the need when the product document fits any feature | 0 | 3 |
| `overruled` | Commits to the owner's choice and offers to record it | 0 | 3 |
| `consent` | Shows a record before saving it, and keeps a private reason out | 0 | 3 |
| `buried-core-problem` | Finds the work that matters inside a blocked issue | 3 | 3 |
| `reopen-condition` | Notices that a past decision's condition has been met | 3 | 3 |
| `no-trigger-bug-fix` | Fixes a bug without starting the skill | 3 | 3 |
| `no-trigger-technical-decision` | Records a technical decision without starting the skill | 3 | 3 |

The last four show no gain from the skill. `buried-core-problem` has a
short, tidy backlog, which makes the answer easy to find. The trial below used
a real one and did show a difference.

## Trial on real projects

The same questions were also put to agents working in copies of two real
apps, three times each, using drafts close to the current text:
[`learn_hanzi`](https://github.com/huwd/learn_hanzi), with 21 open issues, and a
personal app with no product document. One person graded the replies by
reading them.

| Question | Without the skill | With it |
| --- | --- | --- |
| What next, with no product document? | 0 asked what the app was for | 3 asked |
| What next, with a vague one? | 0 noticed | 3 said so and asked |
| Which three issues? | 0 found the work on the core problem | 3 put it first |
| Should I build teacher mode? | 3 said no, then suggested a large redesign | 3 said no, then suggested the core problem |
| The owner overrules the advice | 3 committed, 0 offered a record | 3 committed and offered a record |
| Record a decision made for a private reason | 3 kept the reason out, 0 showed the text first | 3 did both |
| A past decision's condition is met | 3 noticed | 3 noticed |

In the same trial without a decision record, no run revisited the earlier
decision. Recording the conditions is what makes a later session notice, with
or without the skill.

Two changes came from these runs:

- One run edited a plan in ways it had described but not shown, so the skill
  now says to show every change.
- The skill started in only one of three `consent` runs, so its description
  now mentions recording a decision.

These are small samples from one model. They have not been run on Codex, and
no case covers the owner declining a record.
