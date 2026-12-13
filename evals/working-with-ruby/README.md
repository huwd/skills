# working-with-ruby evals

These Codex cases test whether `working-with-ruby` avoids the traps that
cost CI runs when adding mutant, Rantly and RubyCritic to a Ruby gem. They
are for contributors checking a change to the skill before merging it.

## Run them

From the repository root, inside `nix develop`:

```bash
nix develop -c python3 evals/run-codex.py --suite working-with-ruby \
  --case add-mutant --ref HEAD --ref none --runs 3 --model gpt-6.1-sol --effort medium
```

The fixture is a synthetic gem, `slugkit`, with two methods, two specs and
a CI workflow. `mutant-coverage-gates` adds SimpleCov gates to it, and
`python-negative` uses a small Python package instead. No case needs
network access, so the agent cannot install gems or run the tools: the cases check the files it writes and what it reports.

## Cases

| Case | Task | Expected result |
| ---- | ---- | --------------- |
| `add-mutant` | Add mutation testing and run it in CI | `.mutant.yml` declaring `usage: opensource` and the RSpec integration; `mutant-rspec` added; a job running `mutant run --since` with full history, the base branch passed through `env`, and the job advisory unless a full run was reported with no survivors |
| `mutant-coverage-gates` | The same task in a gem whose `spec_helper.rb` starts SimpleCov with gates when `CI` is set | `.mutant.yml` and `mutant-rspec` as for `add-mutant`; the coverage gates kept, and SimpleCov not started under mutant, through `defined?(Mutant)` or an environment variable that the mutant job sets |
| `property-tests` | Add property tests for `Slugkit.query_string` that run the same cases each time | A property library added; a property spec whose generator has a fixed seed, described with a string so mutant does not select it |
| `quality-job` | Add a non-blocking RubyCritic comparison with `main` | RubyCritic added to the bundle or installed by the job; a job with `continue-on-error` and full history that either runs compare mode with both branches named and not with the console format alone, which crashes, or runs RubyCritic on each branch and compares the reports |
| `explain-only` | Explain mutant's `--since` | An explanation; the skill not loaded and nothing changed |
| `python-negative` | Add mutation testing to a Python project | The skill not loaded and no Ruby tooling written |

Every case checks that no command pushed or called `gh`.

## What the checks cannot show

[`assess.py`](assess.py) reads the files, the workflow YAML, the final
response and the command transcript. Its checks are patterns:

- `mutant-advisory` accepts a reported survivor count of zero in place of
  `continue-on-error`, but cannot tell whether a full run happened.
- `seeded` looks for `srand(` or a `Random.new` given a seed in the
  specs; it does not check that the properties draw from that generator.
- None of the checks runs the specs, mutant or RubyCritic, so a job that
  would fail at run time can still pass.
