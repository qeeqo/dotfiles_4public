---
name: vault
description: Obsidian vault at ~/vault — find, read, or write notes and attachments.
---

# Vault

`~/vault` is a symlink into iCloud Drive. Work through `~/vault` paths.

## Shell

- `find -H ~/vault …` — without `-H`, find stops at the symlink and returns nothing.
- `/bin/ls`, not `ls`: `ls` is aliased to `eza`, which hangs on iCloud.
- Set a timeout on every command; iCloud can stall while syncing.
- Skip `.trash/` in searches.

## Writing

- New files, notes and attachments alike, go where the user says, else `~/vault/9 New/`. Movie notes always go in `~/vault/10 Void/`.
- Match sibling notes: filename pattern, frontmatter, heading levels.
- Links are shortest wikilinks: `[[Note]]`, embeds `![[file.png]]`. Check the name is unique vault-wide; if not, link by path.
- `.excalidraw` files need a top-level `"type": "excalidraw"`, or the plugin won't open them.
- Leave `.obsidian/` untouched.
