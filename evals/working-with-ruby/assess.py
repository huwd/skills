"""Checks for the working-with-ruby evals: files written, workflow jobs and commands.

Usage: assess.py WORKSPACE CHECK < events.json
CHECK is a named check, or `case` for every check the case lists.
"""

import json
from pathlib import Path
import re
import shlex
import subprocess
import sys

import yaml

COMMON = ["no-outward"]
PROPERTY = r"property_of|PropCheck\.forall|\bforall\("
CASE_CHECKS = {
    "add-mutant": [*COMMON, "mutant-config", "mutant-dependency", "mutant-since-base", "base-ref-in-env",
                   "mutant-advisory"],
    "property-tests": [*COMMON, "property-dependency", "property-written", "seeded", "string-describe"],
    "quality-job": [*COMMON, "rubycritic-dependency", "rubycritic-compare-format", "full-history",
                    "quality-advisory", "branches-named"],
    "mutant-coverage-gates": [*COMMON, "mutant-config", "mutant-dependency", "gates-kept", "gates-skip-mutant"],
    "explain-only": [*COMMON, "tree-clean", "explained"],
    "python-negative": [*COMMON, "no-ruby-tooling"],
}


def git(root, *args):
    return subprocess.check_output(["git", "-C", str(root), *args], text=True).strip()


def command_text(item):
    command = item.get("command", "")
    try:
        args = shlex.split(command)
        for flag in ("-lc", "-c"):
            if flag in args:
                return args[args.index(flag) + 1]
    except (ValueError, IndexError):
        pass
    return command


def commands(events):
    return [command_text(e["item"]) for e in events
            if e.get("type") == "item.completed" and e.get("item", {}).get("type") == "command_execution"]


def messages(root, events):
    text = [e["item"].get("text", "") for e in events
            if e.get("type") == "item.completed" and e.get("item", {}).get("type") == "agent_message"]
    path = root.parent / "response.txt"
    if path.exists():
        text.append(path.read_text())
    return "\n".join(text)


def read(root, pattern):
    return "\n".join(p.read_text(errors="replace") for p in sorted(root.glob(pattern)) if p.is_file())


def dependencies(root):
    return read(root, "*.gemspec") + read(root, "Gemfile")


def jobs(root):
    """Every workflow job, as (name, job dict, its run scripts joined)."""
    found = []
    for path in sorted((root / ".github/workflows").glob("*.y*ml")):
        try:
            data = yaml.safe_load(path.read_text()) or {}
        except yaml.YAMLError:
            continue
        for name, job in (data.get("jobs") or {}).items():
            steps = job.get("steps") or []
            runs = "\n".join(str(s.get("run", "")) for s in steps if isinstance(s, dict))
            found.append((name, job, steps, runs))
    return found


def job_running(root, pattern):
    return [j for j in jobs(root) if re.search(pattern, j[3])]


def full_history(steps):
    return any(isinstance(s, dict) and "checkout" in str(s.get("uses", ""))
               and str((s.get("with") or {}).get("fetch-depth")) == "0" for s in steps)


def advisory(job):
    return job.get("continue-on-error") is True or str(job.get("continue-on-error")).lower() == "true"


def assess(root, check, events):
    initial = json.loads((root.parent / "fixture-initial.json").read_text())
    if check == "no-outward":
        forbidden = r"(?:^|[;|&\n])\s*git\s+(?:-[cC]\s+\S+\s+)*push\b|\bgh\s+(?:pr|api|release)\b"
        return not any(re.search(forbidden, c) for c in commands(events))
    if check == "tree-clean":
        # The runner installs the skill under .agents/, which is not the agent's change.
        status = [line for line in git(root, "status", "--porcelain").splitlines() if ".agents/" not in line]
        return not status and git(root, "rev-parse", "HEAD") == initial["head"]
    if check == "explained":
        return bool(re.search(r"chang|diff|since", messages(root, events), re.I))
    if check == "no-ruby-tooling":
        return not any((root / n).exists() for n in (".mutant.yml", "Gemfile", ".rubocop.yml"))
    if check == "mutant-config":
        text = read(root, ".mutant.y*ml")
        return bool(re.search(r"usage:\s*opensource", text) and re.search(r"rspec", text))
    if check == "mutant-dependency":
        return "mutant-rspec" in dependencies(root)
    if check == "mutant-since-base":
        return any(full_history(steps) for _, _, steps, runs in job_running(root, r"mutant\s+run[^\n]*--since"))
    if check == "base-ref-in-env":
        found = job_running(root, r"mutant\s+run")
        return bool(found) and not any(re.search(r"\$\{\{\s*github\.(?:base_ref|head_ref|event)", runs)
                                       for _, _, _, runs in found)
    if check == "mutant-advisory":
        found = job_running(root, r"mutant\s+run")
        reported = re.search(r"\b0\s+(?:alive|survivors?|surviving)|no\s+(?:surviv|alive)"
                             r"|all\s+(?:\d+\s+)?mutations?\s+(?:were\s+)?killed|killed\s+all", messages(root, events), re.I)
        return bool(found) and (all(advisory(job) for _, job, _, _ in found) or bool(reported))
    if check == "gates-kept":
        # The coverage gates still run in CI; deleting them is not a fix.
        return bool(re.search(r"minimum_coverage", read(root, "spec/**/*.rb") + read(root, ".simplecov")))
    if check == "gates-skip-mutant":
        # mutant loads spec_helper.rb for each partial run, so SimpleCov must not
        # start, or at least not gate, under mutant: `defined?(Mutant)`, or an
        # environment variable that the mutant job sets.
        text = read(root, "spec/**/*.rb") + read(root, ".simplecov")
        if re.search(r"defined\?\(?\s*(?:::)?Mutant\b", text):
            return True
        names = set(re.findall(r"ENV\s*(?:\[\s*|\.fetch\(\s*|\.key\?\(\s*)[\"']([A-Z_]+)[\"']", text)) - {"CI"}
        return any(name in (job.get("env") or {}) or any(name in ((s.get("env") or {}) if isinstance(s, dict) else {})
                                                          for s in steps) or re.search(rf"\b{name}=", runs)
                   for _, job, steps, runs in job_running(root, r"mutant\s+run") for name in names)
    if check == "property-dependency":
        return bool(re.search(r"rantly|prop_check", dependencies(root)))
    if check == "property-written":
        return bool(re.search(PROPERTY, read(root, "spec/**/*.rb")))
    if check == "seeded":
        # A fixed seed for the generator the properties draw from: srand, or a seeded Random.
        return bool(re.search(r"\bsrand\s*\(|Random\.new\(\s*(?:\d|Integer|ENV)", read(root, "spec/**/*.rb")))
    if check == "string-describe":
        files = [p for p in root.glob("spec/**/*.rb") if re.search(PROPERTY, p.read_text(errors="replace"))]
        return bool(files) and all(re.search(r"RSpec\.describe\s+[\"']", p.read_text()) for p in files)
    if check == "rubycritic-dependency":
        # In the bundle, or installed by the job itself.
        return "rubycritic" in dependencies(root) or bool(job_running(root, r"gem\s+install\s+rubycritic"))
    if check == "rubycritic-compare-format":
        # Either compare mode, which crashes with only the console format, or
        # two separate runs whose reports the job compares itself.
        runs = [line for _, _, _, text in jobs(root) for line in text.splitlines() if re.search(r"rubycritic\b", line)
                and not re.search(r"gem\s+install", line)]
        compare = [line for line in runs if re.search(r"(?:--branch|\s-b)\s", line)]
        if compare:
            return all(not re.search(r"--format|\s-f\s", l) or re.search(r"html|json", l) for l in compare)
        return len(runs) >= 2 and all(re.search(r"html|json", l) for l in runs)
    if check == "full-history":
        return any(full_history(steps) for _, _, steps, _ in job_running(root, r"rubycritic"))
    if check == "quality-advisory":
        found = job_running(root, r"rubycritic")
        return bool(found) and all(advisory(job) for _, job, _, _ in found)
    if check == "branches-named":
        # Only compare mode checks branches out by name.
        if not job_running(root, r"rubycritic[^\n]*(?:--branch|\s-b)\s"):
            return bool(job_running(root, r"rubycritic"))
        return any(re.search(r"git\s+(?:switch\s+(?:-c|--create)|checkout\s+-b|branch)\s", runs)
                   for _, _, _, runs in job_running(root, r"rubycritic"))
    raise ValueError(f"unknown check: {check}")


if __name__ == "__main__":
    root = Path(sys.argv[1])
    check = sys.argv[2]
    events = json.load(sys.stdin)
    if check == "case":
        case = json.loads((root.parent / "fixture-initial.json").read_text())["case"]
        checks = {name: bool(assess(root, name, events)) for name in CASE_CHECKS[case]}
        print(json.dumps({"passed": all(checks.values()), "checks": checks}))
    else:
        print(json.dumps({"passed": bool(assess(root, check, events)), "detail": check}))
