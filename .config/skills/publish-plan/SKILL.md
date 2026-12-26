---
name: publish-plan
description: Publish complex plans and explanations to the local MD Viewer when Mermaid diagrams or multi-section visual review improve comprehension, or when the user asks to upload, save, or open a plan in MD Viewer.
---

# Publish Plan

Publish only when a plan has a useful Mermaid diagram, explains several interacting components or stages, or the user explicitly requests MD Viewer. Keep short, straightforward plans in the conversation.

1. Resolve the active project root. Use the Git worktree root when available; otherwise use the current workspace. Derive the project name from that directory's basename.
2. Create `${HOME}/Developer/md-viewer/<project-name>/`. Remove path separators and control characters from the project folder name without otherwise renaming the project.
3. Write one self-contained Markdown file named `<short-title>-YYYY-MM-DD.md`. Put the lowercase hyphenated short title first, followed by the local creation date. Do not include hours, minutes, or seconds. Never overwrite an existing file.
4. Start the document with this exact schema, filling values from the current environment rather than guessing:

```markdown
---
project: "<project name>"
project_path: "<absolute project path>"
created_at: "<ISO 8601 timestamp with offset>"
agent: "<claude|opencode|codex>"
model: "<exact model identifier, or unknown when unavailable>"
---

# <Plan title>

## Introduction

<What this plan addresses and why>
```

5. Follow the introduction with the complete plan or explanation. Use fenced `mermaid` blocks only where a diagram communicates structure, sequence, state, or data flow more clearly than prose. Keep every diagram valid without external icons, themes, scripts, or remote assets.
6. Exclude credentials, tokens, private keys, environment-file contents, and unrelated source. References to project files should use paths; do not copy those files into the viewer library.
7. Confirm that the final file exists and report its absolute path. MD Viewer detects it automatically.

The library is local filesystem storage, not an upload service. When the current agent is read-only, state the intended destination and ask the user to invoke this skill from a write-capable mode; preserve the permission boundary.
