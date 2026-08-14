# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

A collection of Lua scripts extending Aseprite (pixel-art editor) via its
scripting API (https://github.com/aseprite/api). There is no build, lint, or
test tooling — scripts are plain `.lua` files loaded directly by Aseprite's
Lua interpreter at runtime. "Testing" a change means running it inside
Aseprite itself.

## Setup / how scripts get loaded

See README.md — `scripts/` is symlinked into Aseprite's user scripts
folder, so editing a file here edits the live script directly (no sync
step, but Aseprite needs a restart to pick up some changes).

## Repo layout

- `scripts/*.lua` — tools tracked in this repo.
- Third-party scripts (e.g. `scripts/Tags-To-Sheets/`) are gitignored —
  kept on disk only so Aseprite can load them, not part of this codebase.
  Expect more of these to appear over time; check `.gitignore` for the
  current list rather than assuming this is the only one.

## Conventions

- Scripts here are AI-generated, not hand-written (see README disclaimer) —
  review Aseprite API usage carefully, since there's no compiler/test suite
  to catch mistakes.
- Follow the style of `export-tags.lua` for new scripts: guard on
  `app.activeSprite`, use `Dialog` for user confirmation/options before
  destructive or file-writing operations, and print a completion message at
  the end.
