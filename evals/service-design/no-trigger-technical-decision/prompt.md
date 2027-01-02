---
max_turns: 30
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---

We're storing sessions in SQLite instead of JSON files, because two browser tabs could overwrite each other's file. Write a short decision record for that in docs/decisions/.
