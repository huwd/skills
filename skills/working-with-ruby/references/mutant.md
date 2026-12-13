# Mutation testing with mutant

mutant changes one piece of code at a time, such as deleting a call,
swapping a condition or replacing an argument with `nil`, and runs the
specs. A mutation the specs still pass with is a survivor: a behaviour
nothing checks. Coverage shows which lines ran; mutant shows whether any
spec would notice them changing.

## Set it up

Add `mutant-rspec` as a development dependency and copy
[../assets/mutant.yml](../assets/mutant.yml) to `.mutant.yml`, setting
`requires` to the library's entry point and `subjects` to its namespace.
mutant is free for open-source projects; `usage: opensource` declares it,
and a commercial project needs a licence instead.

```bash
bundle exec mutant run                     # every subject
bundle exec mutant run --since origin/main # only code changed since main
bundle exec mutant run 'Foo::Bar#baz'      # one method
```

A survivor prints as `evil:Subject:file:line` followed by a diff of the
mutation. The summary's `Alive:` count is the number of survivors.

### Keep coverage gates out of mutant's runs

mutant loads `spec_helper.rb` for every partial run. If SimpleCov starts
there with coverage gates, it measures only the specs mutant chose, fails
the gates and exits with status 2. The mutant job then fails even when
every mutation is killed. In CI, where the gates are on, this happens on
every run. Do not start SimpleCov under mutant:

```ruby
unless defined?(Mutant)
  require "simplecov"
  SimpleCov.start do
    # existing configuration and gates
  end
end
```

Check `spec_helper.rb` before adding the CI job; a local run without `CI`
set will not show the failure. Coverage of 0 lines out of 0 is a sign that
mutant loaded the library before SimpleCov started: the guard is still
needed, since a change to load order can switch the gates back on.

## Know which specs mutant runs

mutant does not run the whole suite against a method. It runs the
examples whose example group description names that method's subject,
choosing the **most specific** match:

- For `Foo#bar`, examples under `RSpec.describe Foo` and `describe "#bar"`
  run, and if any `describe "#bar"` group exists, **only** those run.
  Specs elsewhere that happen to exercise `#bar` are ignored.
- A new spec file starting `RSpec.describe Foo` adds its examples to every
  `Foo` subject, but a new `describe "#bar"` group anywhere narrows `#bar`
  to that group. Adding a focused group can therefore create survivors in
  code that was fully killed before.
- Property specs and other cross-cutting specs should describe with a
  string, such as `RSpec.describe "Property: redirect handling"`, so they
  do not capture selection.

When a survivor appears in code a spec clearly covers, check which group
mutant selected before writing a new spec.

## Kill survivors

Prefer, in order:

1. **A spec that pins the behaviour**: assert the full error message, the
   exact headers, the returned value rather than its truthiness, or that a
   caller's hash is left unchanged.
2. **Simpler code**, where the mutation makes no difference: the code
   contains something unnecessary. A nil guard mutant can delete because
   `&.` already handles nil, or a `.to_s` on what is always a string, can
   go.
3. **`# mutant:disable - <reason>`** above the method, only for a truly
   equivalent mutation, such as `super()` mutated to `super` where the
   parent takes no arguments. Give the reason.

Do not add `.to_s`, `Array()` or similar conversions to satisfy a spec: they
create new mutations of their own. Re-run mutant on the subject after each
fix, since one fix can expose another survivor.

## Run it in CI

Run `--since origin/<base branch>` on pull requests, so the job checks the
code the pull request changes. It needs full history (`fetch-depth: 0`).
Pass the base branch through an environment variable rather than
interpolating `${{ github.base_ref }}` into the script.

Add the job as advisory first, with `continue-on-error: true`. Make it
blocking once a full run reports no survivors, and say so in the
repository's agent instructions with the commands above, so contributors
know a survivor fails their pull request. The job takes about a minute for
a small gem; a full run takes longer as the code grows.
