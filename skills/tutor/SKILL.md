---
name: tutor
user-invocable: true
disable-model-invocation: true
description: Toggle the English Tutor hook on or off
---

Toggle the English Tutor hook on or off.

Determine the plugin root directory by going up 2 directories from the location of this SKILL.md file (i.e., the `claude-skills-english-tutor` plugin root).

Check if the file `.disabled` exists at the plugin root:
- If it exists → delete it (enable tutor) → tell user: "English Tutor: ON ✅"
- If it doesn't exist → create it (disable tutor) → tell user: "English Tutor: OFF ⛔"

Use the Bash tool to check and toggle. Keep your response to one line.
