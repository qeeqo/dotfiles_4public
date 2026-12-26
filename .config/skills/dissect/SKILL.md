---
name: dissect
description: Explain a code snippet line by line for a beginner, including its syntax, imports, data flow, and runtime behavior.
disable-model-invocation: true
argument-hint: "Paste a code snippet"
---

# Dissect

Explain the provided code for a beginner programmer.

1. State the snippet's overall purpose.
2. Explain every line in order, including important syntax, keywords, symbols, variables, functions, and types.
3. For each import, identify whether it is built-in, third-party, or local; where it comes from; and what it provides.
4. Trace the runtime flow and show what data enters, changes, and leaves.
5. Define unfamiliar terms and use a small example when helpful.
6. Mention important assumptions, edge cases, or missing context.
7. End with a short takeaway.

Inspect relevant workspace files when the snippet comes from the current codebase. Separate confirmed facts from assumptions and do not modify files unless asked.
