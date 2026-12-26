---
name: sumarize
description: Turn the current conversation or work into a concise, self-contained summary that can be copied into another agent, document, or message.
disable-model-invocation: true
argument-hint: "What should be summarized?"
---

# Sumarize

Create a concise, copy-ready Markdown summary of the requested subject using the current conversation and available context.

Include only what is relevant:

- Background and purpose
- Important facts and decisions
- Work completed
- Evidence or file references
- Recommendations or next steps
- Open questions

Clearly distinguish confirmed facts from assumptions. Preserve essential technical details, redact sensitive information, and remove repetition, filler, and abandoned ideas.

Return only the final Markdown summary in a fenced `markdown` block. Do not modify files.
