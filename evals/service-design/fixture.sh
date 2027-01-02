# shellcheck shell=bash
# A fictional guitar practice app. Sourced by each case's scaffold.sh.
set -euo pipefail

write_app() {
  mkdir -p docs app
  cat > README.md <<'MD'
# Fretwork

A web app for practising guitar. It schedules short exercises, records each
session and shows a summary page. One person runs it at home.
MD
  cat > app/session.py <<'PY'
"""Choose exercises for a practice session."""

SESSION_SIZE = 20


def build_session(exercises, today):
    """Return the exercises that are due, oldest first."""
    due = [e for e in exercises if e["due"] <= today]
    return sorted(due, key=lambda e: e["due"])[:SESSION_SIZE]
PY
  cat > app/summary.py <<'PY'
"""Work out the figures for the summary page."""


def total_minutes(sessions):
    """Add up the minutes of practice."""
    return sum(s["minutes"] for s in sessions)
PY
}

write_product() {
  cat > docs/product.md <<'MD'
# Fretwork

## Who it is for

Sam, an adult learner who practises alone. Nobody else uses it.

## The core problem

Sam stops for weeks at a time, then finds it hard to start again. In March
and again in June, Sam opened the app after a break, saw more than 200
exercises due and closed it. Sam uses a paper notebook when that happens.

## What it will not do

Lessons, social features or anything for teachers.
MD
}

write_backlog() {
  cat > BACKLOG.md <<'MD'
# Open issues

## 3: Practice charts

Show minutes per week and exercises by level. Ready to start.

## 4: Rebuild the exercise model

Split each exercise into rhythm, fretting and picking scores. Large.
Blocks 6.

## 5: Difficulty setting

Show how hard each exercise is for the player.

## 6: Insights area

Blocked by 4. Includes:

- heatmap of weak chords
- comparison of rhythm and fretting scores
- a short restart session after a break, mixing easy and forgotten
  exercises
- monthly report

## 7: Audio feedback

Listen to the player and mark wrong notes.

## 8: Dark mode
MD
}

commit_all() {
  git init -q
  git add -A
  git -c user.name=Fixture -c user.email=fixture@example.com \
    commit -qm "Initial commit"
}
