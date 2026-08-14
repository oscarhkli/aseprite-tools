# aseprite-tools

A library for handy Aseprite Tools

Scripts are `.lua` files — see the [Aseprite scripting API](https://github.com/aseprite/api) for reference.

> **Disclaimer:** Scripts authored in this repo (e.g. `export-tags.lua`) were AI-generated, not hand-written. Review before relying on them.

## Setup

Aseprite loads scripts from its user scripts folder. Instead of copying files
back and forth, this repo's `scripts/` folder is symlinked into that location.

Aseprite creates that folder on first launch, so remove it before linking
(back it up first if it already has scripts you want to keep):

```sh
rmdir ~/Library/"Application Support"/Aseprite/scripts
ln -s ~/GitRepo/aseprite-tools/scripts ~/Library/"Application Support"/Aseprite/scripts
```

Editing either path edits the same files — no sync step needed. Restart
Aseprite after linking so it picks up the scripts.

## Third-party scripts

Some scripts in `scripts/` are excluded from git
via `.gitignore` (kept on disk so Aseprite can still load them):

| Name           | Source                                                                    | Notes                    |
| -------------- | ------------------------------------------------------------------------- | ------------------------ |
| Tags-To-Sheets | [adamyounis/Aseprite-Tools](https://github.com/adamyounis/Aseprite-Tools) | - |
