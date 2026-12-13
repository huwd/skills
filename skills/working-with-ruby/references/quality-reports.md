# Quality reports: RubyCritic and debride

RubyCritic combines reek (code smells), flay (duplication) and flog
(complexity) into a score and an HTML report. debride lists methods
nothing in the code calls. Both report things to judge, not failures, so
they run as an advisory job and a `rake quality` task, never as a gate.

## RubyCritic

Add `rubycritic` as a development dependency.

```bash
bundle exec rubycritic lib --no-browser --format console --format html
```

To compare a pull request with its base branch, RubyCritic checks each
branch out by name in the working tree. That has three consequences:

- **The tree must be clean.** RubyCritic aborts on uncommitted changes to
  tracked files. Commit before running it locally.
- **Both sides need branch names.** In CI the pull request is checked out
  on a detached HEAD, so name it and the base first:
  `git switch --create rubycritic-head` and
  `git branch rubycritic-base "origin/${BASE_REF}"`. The job needs
  `fetch-depth: 0`.
- **Compare mode fails with only the console format.** It crashes
  writing `tmp/rubycritic/compare/build_details.txt`, the file that holds
  both scores. `--format html` or `--format json` writes it; HTML also
  gives the report worth uploading.

Copy that file into the job summary and upload `tmp/rubycritic` as an
artifact. [../assets/ci-jobs.yml](../assets/ci-jobs.yml) has the job.
RubyCritic writes to `tmp/`, which should be in `.gitignore`.

## debride

debride 1.15 depends on `prism ~> 1.7`, which conflicts with bundles that
use prism 2, as current RuboCop does. Keep it out of the bundle: install
it with `gem install debride --version <x.y.z>` and, from Rake, run it
inside `Bundler.with_unbundled_env`, or the bundle's `RUBYOPT` makes it
load the bundle's prism and fail. Note the version in a comment, since
Dependabot cannot see it.

A gem's public API looks unused to debride, because only the gem's users
call it. List those methods in `.debride-allowlist`, one name per line,
and pass it with `--whitelist .debride-allowlist`. A line written as
`/regexp/` matches by pattern; any other line is a method name, so a line
starting with `#` never matches a method and works as a comment. With the
public API listed, the report starts empty and shows only new methods
nothing calls.

Treat each finding as a question: delete dead code, or add genuinely
public API to the allowlist.

## rake quality

```ruby
desc "Report complexity, duplication and smells (RubyCritic), and methods nothing calls (debride)"
task :quality do
  sh "bundle exec rubycritic lib --no-browser --format console --format html"
  Bundler.with_unbundled_env do
    if system("debride --help", out: File::NULL, err: File::NULL)
      sh "debride --whitelist .debride-allowlist lib"
    else
      warn "debride is not installed; skipping it. Install it with: gem install debride"
    end
  end
end
```
