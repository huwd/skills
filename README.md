# skills

Reusable agent skills for Claude Code, Codex, OpenCode and other harnesses
that read the [Agent Skills](https://agentskills.io/specification) format.

## Skills

| Skill | What it does |
| ----- | ------------ |
| [`authoring-skills`](skills/authoring-skills) | Creates or changes skills from concrete workflows and observed failures, then verifies the change |
| [`reviewing-skills`](skills/reviewing-skills) | Reviews skills without edits and traces failures to the appropriate remedy |
| [`commit-messages`](skills/commit-messages) | Organises changes into reviewable commits and writes grounded messages while preserving user work |
| [`pull-requests`](skills/pull-requests) | Estimates review time for a branch, recommends splitting one that is too big to review, and writes a description that guides the reviewer |
| [`managing-releases`](skills/managing-releases) | Records shipped changes under `[Unreleased]`, prepares minimal release pull requests and publishes through the repository's mechanism |
| [`repo-ci`](skills/repo-ci) | Sets up GitHub Actions CI with read-only jobs, actions locked to commits verified against their release tags, and Dependabot with a cooldown |
| [`dependabot-pr-review`](skills/dependabot-pr-review) | Reviews one or all open Dependabot PRs and gives a merge / verify / investigate / hold verdict |
| [`technical-writing`](skills/technical-writing) | Writes and edits Markdown to the repository's style guide, and checks it with the repository's linters |
| [`service-design`](skills/service-design) | Helps decide what is worth building: checks the needs are understood, names the core problem, challenges weak choices, and records trade-offs with consent |
| [`interface-design`](skills/interface-design) | Designs, builds and reviews web interfaces from the project's design system or named tokens, with research-backed interaction rules, dark mode, focus and an audit for LLM interface smells |
| [`huwd-house-style`](skills/huwd-house-style) | Applies Huw's personal visual style, in reading and tool densities, as CSS tokens and a Tailwind theme (draft) |

## Installing

The catalogue describes the source checkout. Entries under `[Unreleased]`
in [the changelog](CHANGELOG.md) are not available in published bundles yet.
Use the development instructions below to work on an unreleased skill.

Each release is published as a versioned bundle, installed with
[agent-manager](https://github.com/ai-agent-manager/agent-manager) into Claude
Code and the shared `~/.agents/skills`, which Codex and OpenCode read. From a
checkout of this repository:

```bash
npx @ai-agent-manager/cli@1.23.1 https://huwd.github.io/skills/ \
  --config config/ai-skills.yml
```

Run it again to update. [`config/ai-skills.yml`](config/ai-skills.yml) picks
the skills and tools, and can pin a version. Skills install under their own
names, such as `/technical-writing`. See
[decision 0004](docs/decisions/0004-install-from-versioned-bundles.md).

To work on a skill, symlink its directory instead, as described in
[`docs/skill-format.md`](docs/skill-format.md).

## Releasing

Each skill records its own stable SemVer in `metadata.version`. Changes to
any files in a skill directory require an increased skill version.

Record skill changes under `## [Unreleased]` in
[`CHANGELOG.md`](CHANGELOG.md). Release preparation is a separate step:
increase the root [`VERSION`](VERSION) and move the selected entries into
a matching `## [X.Y.Z]` section. Several skill updates can share a release.
Choose the bundle bump from the changes since the previous release: patch
for fixes, minor for new skills or backwards-compatible functionality, and
major for breaking changes. Below 1.0.0, while the catalogue is still
settling, breaking changes take a minor bump instead, and are marked
**Breaking** in the changelog with what users need to do. From 1.0.0,
breaking changes take a major bump. Individual skill versions remain
independent of the bundle version.

After the merged commit passes CI on `main`, the Release workflow creates
`vX.Y.Z`, builds the bundle and checksum, attaches them to a GitHub Release,
and republishes Pages. The matching changelog entry supplies the release
notes. Unchanged bundle versions do not create releases. CI checks version
format, decreases, changed skills and changelog entries. It does not
require a skill change and bundle release to share a pull request.

Retry an interrupted publication by rerunning that commit's CI workflow.
Existing tags must identify the same commit and existing assets must match;
published assets are never overwritten. Run Release manually to rebuild
Pages from existing releases without creating a release.

Before the first release, enable GitHub Pages with GitHub Actions as its
source. No manual tag push is needed.

## Checks

Every pull request runs static checks, none of which call a model: skill
validation, a static security scan, Markdown linting, prose checks with
[Vale](https://vale.sh/), shell linting, secret scanning, workflow audits,
and [bats](https://github.com/bats-core/bats-core) tests for the scripts in
`.github/scripts/`. Run the same checks locally with
[pre-commit](https://pre-commit.com/): most before each commit, Vale
before each push. `nix develop` provides every tool they need:

```bash
nix develop                                       # a shell with the tools
pre-commit install                                # once
pre-commit run --all-files                        # every commit check
pre-commit run --all-files --hook-stage pre-push  # Vale
```

Vale fails on errors, such as misspellings, and reports warnings as
advice; `.github/scripts/check-prose.sh --minAlertLevel=suggestion` shows
all of it. Add project terms to
`.vale/styles/config/vocabularies/Skills/accept.txt`. See
[decision 0005](docs/decisions/0005-check-prose-with-vale.md).

Skill behaviour is tested with evals, run locally before merging a change
to a skill, for example `evals/technical-writing/run.sh`. See
[decision 0001](docs/decisions/0001-run-evals-locally.md) and
[decision 0002](docs/decisions/0002-static-checks-in-ci.md).

## Layout

```text
skills/<skill-name>/SKILL.md   # one directory per skill
docs/skill-format.md           # authoring conventions
docs/plan.md                   # plan and progress
docs/decisions/                # decision records
evals/<skill-name>/            # eval suites, not installed with skills
```

## Licence

[MIT](LICENSE). `dependabot-pr-review` is adapted from
[thoughtbot/dependabot-review-skill-thoughtbot](https://github.com/thoughtbot/dependabot-review-skill-thoughtbot)
and carries its copyright notice in [its own `LICENSE`](skills/dependabot-pr-review/LICENSE).
The authoring and review skills draw on GitLab B.V.'s MIT-licensed
authoring skill and retain its notice in their own licence files. These
notices travel with each skill when installed on its own.
