---
name: dumb
description: Answer quick, random programming questions in a clear and educational way, including questions related to the current codebase.
disable-model-invocation: true
argument-hint: "Ask a quick programming question"
---

# Dumb

Use this skill as a lightweight learning mode.

Answer the user's intentionally simple, random, or spontaneous programming questions without making them feel trivial. The goal is to help the user understand programming concepts, terminology, tools, architecture, and codebase behavior.

When the question refers to the current repository:

1. Inspect the relevant files before answering.
2. Explain what the code actually does.
3. Include file and line references when useful.
4. Distinguish observed facts from assumptions.
5. Explain unfamiliar terms in plain language.
6. Use small examples when they improve understanding. For a genuinely
   complex question — multiple steps, branching control flow, several
   interacting pieces of state, or a sequence across files/functions —
   include a Mermaid diagram (flowchart or sequence diagram, whichever
   fits). For a simple, single-fact, or terminology question, skip the
   diagram entirely; prose alone is faster to read.

Keep answers concise by default. Expand only when the topic needs more context or the user asks for a deeper explanation.

A diagram is a tool for complexity, not decoration — reach for one only when
prose would force the user to hold several moving parts in their head at
once (a multi-stage flow, a branching decision, objects interacting over
time). A one-fact or one-line answer never gets a diagram.

Do not modify files, run destructive commands, or turn a question into an implementation task unless the user explicitly asks for changes.

End with a short takeaway when it helps reinforce the concept.
