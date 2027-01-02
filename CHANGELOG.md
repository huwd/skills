# Changelog

## [Unreleased]

## [0.7.0]

- service-design 0.1.1: stop treating diagnosis and delivery as
  alternatives. Work that is cheap to undo still needs a stated guess at
  the problem, and shipping is how to test it.

- Add service-design 0.1.0: decide what is worth building in a personal
  project or small product. Checks that the needs are understood before
  recommending anything, judges options against the core problem,
  challenges once and then commits to the owner's decision. Offers to
  record trade-offs with the conditions that would reopen them, and shows
  the exact text before writing it. Includes an interview guide and a
  product document template.

- Add interface-design 0.1.0: design, build and review web interfaces.
  Follows the project's design system first, or sets up named tokens for
  spacing, type, colour roles with dark values and focus before building.
  Applies interaction rules from the GOV.UK Design System's published
  research without its identity, audits for LLM interface smells, and
  checks contrast with `scripts/contrast.py`.

- Add huwd-house-style 0.1.0: Huw's personal visual style as CSS tokens
  and a Tailwind v4 theme, with reading and tool densities. Ink on
  blue-tinted paper (`#f5f7fa`, or `#171a23` in dark mode), the system
  sans, quiet titles with a heavy rule, 3px corners, and royal blue
  marking only the current page and keyboard focus. Links are ink with a
  blue underline; visited links turn violet.

- repo-ci 0.1.3: `verify-pins.sh` no longer reports a locked action as
  `UNPINNED` when its owner or repository name has capital letters. It now
  fails in four cases that used to pass: a `uses` line it cannot read, a
  floating ref on a last line with no newline, a missing file, and a SHA
  pin whose comment is a branch or a SHA. Repositories that copied the
  script need to copy it again.

## [0.6.1]

- working-with-ruby 0.1.1: keep SimpleCov from starting under mutant.
  mutant loads `spec_helper.rb` for each partial run, so coverage gates
  judged that run alone and failed the mutant job even when every
  mutation was killed.

- repo-ci 0.1.2: `verify-pins.sh` prints `-` for the date of a tag with no
  release, and for the latest release of a repository with none. It
  printed GitHub's error JSON in those columns, because `gh api` writes
  the error body to stdout when a request fails.

## [0.6.0]

- Add working-with-ruby 0.1.0: add and maintain code-quality tooling in a
  Ruby project, one pull request per tool: coverage gates, RuboCop with a
  generated exclusion file, bundler-audit, mutation testing with mutant,
  property-based tests with Rantly and advisory RubyCritic and debride
  reports. Covers how mutant selects specs, repeatable property seeds,
  RubyCritic's compare mode in CI, running debride outside the bundle, and
  checking that each new check fails on broken code.

- repo-ci 0.1.1: `verify-pins.sh` finds an action at a path inside its
  repository, such as `github/codeql-action/init`, in `actions.lock`, which
  keys it by the repository. It reported every such action as `UNPINNED`,
  so the Verify SHA pins job failed in any repository using one, such as
  a repository running CodeQL.

## [0.5.0]

- commit-messages 0.2.2: point a series headed for a pull request to
  pull-requests, which checks its size and writes the description.

- pull-requests 0.1.1: when asked only to prepare a pull request, leave the
  description where the user will find it and ask before pushing or
  opening it.

- Add pull-requests 0.1.0: estimate review time for a branch from the
  lines that need judgement, recommend splitting a branch too big for one
  review, and write a description with a reading guide that separates
  core, mechanical and generated changes. Opens a pull request only with
  approval.

## [0.4.0]

- authoring-skills 0.1.1, commit-messages 0.2.1 and reviewing-skills 0.1.1:
  remove README notes saying the skill is unreleased; all three are in
  published bundles.

- Add repo-ci 0.1.0: set up GitHub Actions CI with read-only workflows,
  one job per check, actions locked through `gh actions-lock` to commits
  resolved from their release tags, a verify job, and Dependabot with a
  cooldown. Checks existing pins against their tags and reports release
  dates against the cooldown.

## [0.3.0]

- technical-writing 0.3.1: the Generic Vale layer accepts acronym plurals
  such as `APIs` with a spelling filter instead of a vocabulary entry,
  which made `Vale.Terms` flag almost every word ending in "s" in
  repositories that enable the `Vale` style. Its spelling rule also accepts
  possessives such as "skill's", which the en_GB dictionary rejects.

- dependabot-pr-review 0.1.1: British spellings throughout, including the
  "Merge Behaviour" heading.

- technical-writing 0.3.0: plan a document's message and outline before
  drafting, keep evidence with the point it supports, inventory facts
  before restructuring, and keep corrections and small additions
  proportional.

- commit-messages 0.2.0: disclose the agent's part in commits with an
  `Assisted-by` or `Generated-by` trailer when project rules are silent,
  keep tool-added `Co-Authored-By` and leave `Signed-off-by` to the human.

- Replace do-release with managing-releases 0.2.0: record each shipped
  change under `[Unreleased]`, prepare minimal release pull requests, choose
  the bump from the recorded changes and never tag before merge. **Breaking:**
  the skill ID changes; replace `do-release` with `managing-releases` in
  agent-manager configurations.

## [0.2.0]

- Add commit-messages 0.1.0: plan reviewable commit series, use Conventional
  Commits by default and make requested commits while preserving existing
  staging, hooks and signing.

- technical-writing 0.2.0: plan new documents around their reader, purpose
  and type; keep session wording and stray instructions out of records;
  read new documents cold before finishing.

- Add authoring-skills and reviewing-skills at 0.1.0: separate authoring
  and read-only diagnosis, with local behavioural eval fixtures.

## [0.1.0]

- Publish reproducible, checksummed skill bundles through GitHub Releases
  and GitHub Pages.
- Include dependabot-pr-review, do-release and technical-writing at 0.1.0.
- Validate skill and bundle versions; publish bundle version increases after CI.
