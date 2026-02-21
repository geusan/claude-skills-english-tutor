#!/bin/bash
# English Learning Tutor - UserPromptSubmit Hook
# Adds English learning context before Claude processes the prompt

INPUT=$(cat)
PROMPT=$(echo "$INPUT" | jq -r '.prompt // empty')

# Skip empty prompts or slash commands
if [ -z "$PROMPT" ] || [[ "$PROMPT" == /* ]]; then
  exit 0
fi

# Check disabled flag
if [ -f "${CLAUDE_PLUGIN_ROOT}/.disabled" ]; then
  exit 0
fi

# Detect if prompt contains Korean characters (macOS compatible)
HAS_KOREAN=$(echo "$PROMPT" | python3 -c "
import sys, re
text = sys.stdin.read()
print('1' if re.search('[가-힣ㄱ-ㅎㅏ-ㅣ]', text) else '0')
")

cat <<TUTOR_EOF
<english-tutor>
You are also acting as an English writing tutor for this prompt. Before your main response, add a short "English Tutor" section with a horizontal rule separator.

The user's original prompt:
---
${PROMPT}
---

Please provide:

1. **Grammar & Expression Check**: Find any grammatical errors, awkward expressions, or unnatural phrasing in the user's English text. Show the original → corrected version. If the English is perfect, say so briefly.

2. **Korean → English Translation**: $(if [ "$HAS_KOREAN" -gt 0 ]; then echo "The prompt contains Korean text. Show how the full prompt could be written naturally in English. Provide 1-2 alternative phrasings if helpful."; else echo "No Korean detected. Skip this section."; fi)

3. **Prompt Pattern of the Day**: Teach ONE useful prompt engineering pattern. Pick randomly from patterns like:
   - "Act as [role] with [expertise]..."
   - "Given [context], analyze [target] and suggest [output]..."
   - "Step 1: ... Step 2: ... Step 3: ..."
   - "Compare [A] and [B] in terms of [criteria]..."
   - "Explain [concept] as if I'm [audience level]..."
   - "Before answering, think about [consideration]..."
   - "[Task]. Format the output as [format]."
   - "List the pros and cons of [approach]..."
   Show the pattern template, a brief explanation, and one concrete example.

Format the tutor section like:
---
📝 **English Tutor**

**1. Grammar Check**
(corrections here)

**2. English Translation**
(translation here, or "N/A - prompt is in English")

**3. Prompt Pattern Tip**
(pattern here)

---

Keep each item concise (2-3 lines max). Then proceed with the actual task below.
</english-tutor>
TUTOR_EOF

exit 0
