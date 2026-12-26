---
name: socratic
description: Check the user's own attempt (code, type, answer, reasoning) against what's correct without revealing the answer — confirm, or hint toward the fix.
disable-model-invocation: true
argument-hint: "Paste your attempt to check"
---

# Socratic

Check the user's own attempt against the correct answer without stating that answer outright.

1. Identify what the user is attempting and the correct target — infer it from the conversation, or inspect relevant workspace files when the attempt refers to the current codebase.
2. Compare the attempt against that target silently. Do not paste a corrected version of their code, type, or answer at any point in this skill.
3. If the attempt is fully correct: confirm plainly and explain briefly why it's correct.
4. If the attempt is partially correct: say what's right first, then treat the remaining part like step 5.
5. If the attempt is wrong or incomplete: point at the specific location (line, token, field) that's off, and ask a guiding question or give one hint that lets the user rederive the fix themselves. Do not name the fix.
6. If the user tries again and is still stuck, escalate to a more specific hint on the same point — e.g. naming the exact concept or type involved — while still withholding the literal answer or corrected code.
7. Give the literal answer only if the user explicitly asks to just be told, or asks to give up.
8. End by inviting another attempt, unless the exchange already ended in step 7.
