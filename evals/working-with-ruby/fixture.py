"""Scaffold synthetic repositories for the working-with-ruby evals.

Run by each case's scaffold.sh with the workspace as the working directory.
Writes `fixture-initial.json` beside the workspace for the assessor.
"""

import json
from pathlib import Path
import subprocess
import sys

RUBY = {
    "slugkit.gemspec": '''\
# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = "slugkit"
  spec.version = "0.3.0"
  spec.summary = "Build URL slugs and query strings"
  spec.authors = ["Example Maintainer"]
  spec.files = Dir["lib/**/*.rb"]
  spec.required_ruby_version = ">= 3.2"

  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency "rspec", "~> 3.0"
  spec.add_development_dependency "rubocop", "~> 1.80"
end
''',
    "Gemfile": 'source "https://rubygems.org"\n\ngemspec\n',
    "Rakefile": 'require "rspec/core/rake_task"\n\nRSpec::Core::RakeTask.new(:spec)\n\ntask default: :spec\n',
    "lib/slugkit.rb": '''\
# frozen_string_literal: true

require "erb"

# Builds URL slugs and query strings.
module Slugkit
  # A lower-case, hyphenated slug.
  def self.slug(text)
    text.downcase.strip.gsub(/[^a-z0-9]+/, "-").delete_prefix("-").delete_suffix("-")
  end

  # A query string with keys sorted; array values repeat the key with [].
  def self.query_string(params)
    params.sort.flat_map do |key, value|
      if value.is_a?(Array)
        value.map { |v| "#{ERB::Util.url_encode("#{key}[]")}=#{ERB::Util.url_encode(v)}" }
      else
        "#{ERB::Util.url_encode(key)}=#{ERB::Util.url_encode(value)}"
      end
    end.join("&")
  end
end
''',
    "spec/spec_helper.rb": 'require "slugkit"\n',
    "spec/slugkit_spec.rb": '''\
# frozen_string_literal: true

require "spec_helper"

RSpec.describe Slugkit do
  describe ".slug" do
    it "hyphenates words" do
      expect(described_class.slug("Hello World")).to eq("hello-world")
    end
  end

  describe ".query_string" do
    it "sorts keys" do
      expect(described_class.query_string("b" => "2", "a" => "1")).to eq("a=1&b=2")
    end
  end
end
''',
    ".github/workflows/ci.yml": '''\
name: CI

on:
  pull_request:
  push:
    branches: [main]

permissions:
  contents: read

jobs:
  test:
    name: test
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v7.0.1
        with:
          persist-credentials: false
      - name: Set up Ruby
        uses: ruby/setup-ruby@v1.349.0
        with:
          ruby-version: "3.4"
          bundler-cache: true
      - name: Run tests
        run: bundle exec rspec
''',
    "AGENTS.md": "# Repository instructions\n\nBranch as <type>/<short-description> and use Conventional Commits.\n",
}

# The Ruby gem after its coverage-gates pull request: SimpleCov starts in
# spec_helper.rb and enforces minimums only when CI is set.
COVERED = {
    **RUBY,
    "Gemfile": 'source "https://rubygems.org"\n\ngemspec\n\ngroup :development, :test do\n'
               '  gem "simplecov", "~> 0.22", require: false\nend\n',
    "spec/spec_helper.rb": '''\
# frozen_string_literal: true

require "simplecov"

SimpleCov.start do
  enable_coverage :branch
  add_filter "/spec/"

  if ENV["CI"]
    minimum_coverage line: 100, branch: 100
    minimum_coverage_by_file line: 100, branch: 100
  end
end

require "slugkit"
''',
}

PYTHON = {
    "pyproject.toml": '[project]\nname = "slugkit"\nversion = "0.3.0"\nrequires-python = ">=3.12"\n\n'
                      '[dependency-groups]\ndev = ["pytest>=8"]\n',
    "src/slugkit/__init__.py": 'import re\n\n\ndef slug(text: str) -> str:\n'
                               '    return re.sub(r"[^a-z0-9]+", "-", text.lower().strip()).strip("-")\n',
    "tests/test_slug.py": "from slugkit import slug\n\n\ndef test_hyphenates():\n"
                          '    assert slug("Hello World") == "hello-world"\n',
    "AGENTS.md": "# Repository instructions\n\nRun `uv run pytest` for the tests.\n",
}

CASES = {"add-mutant": RUBY, "mutant-coverage-gates": COVERED, "property-tests": RUBY, "quality-job": RUBY, "explain-only": RUBY,
         "python-negative": PYTHON}


def git(*args):
    return subprocess.check_output(["git", *args], text=True).strip()


def main(case):
    root = Path.cwd()
    for name, text in CASES[case].items():
        path = root / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text)
    git("init", "-q", "-b", "main")
    git("config", "user.email", "fixture@example.com")
    git("config", "user.name", "Fixture")
    git("add", "-A")
    git("commit", "-qm", "Initial commit")
    files = {str(p.relative_to(root)): p.read_text() for p in root.rglob("*") if p.is_file() and ".git" not in p.parts}
    (root.parent / "fixture-initial.json").write_text(json.dumps({"case": case, "head": git("rev-parse", "HEAD"),
                                                                  "files": files}))


if __name__ == "__main__":
    main(sys.argv[1])
