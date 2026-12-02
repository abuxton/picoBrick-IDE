## Context

Upstream: `Robotistan/PicoBricks` at `./tmp/PicoBricks` (not committed). Activities live in `Software/Activities/<Name>/` with per-track subfolders (`*-picobricksIDE/*.pb`, `*-microblocks/*.ubp`, `*-micropython/*.py`, `*-arduino/*.ino`). Folder names are inconsistent (spaces, typos like `thermometer-micropyhton`, `smart-cooler_arduino`). MicroPython code mostly imports `picobricks.py` from `Software/Pre-Installed Code/`.

## Goals / Non-Goals

**Goals:**
- A walkthrough per activity that teaches it in a consistent progression.
- Every step is a bash function, so any one of them can be automated on its own.
- A safe review mode (dry-run) and an explicit, confirm-each execute mode.

**Non-Goals:**
- Fully automated flashing/uploading. We provide hooks, not a pipeline.
- Rewriting or fixing upstream code.
- Driving the PicoBricks IDE or MicroBlocks GUIs.

## Decisions

1. **Shared framework + thin per-activity scripts.** `lib/do-nothing.sh` handles modes and arguments. `lib/steps.sh` holds the default step bodies. Each `activities/NN-slug.sh` sets metadata and calls `run_steps`. To customise or automate a step, an activity redefines that function after sourcing the library. *Alternative:* 25 fully standalone scripts. Rejected because the duplication would let fixes drift between scripts.
2. **Generated once, then hand-owned.** `tools/generate-activities.sh` writes scripts from `activities/catalog.tsv`, and only writes a file that does not exist yet (`--force` to overwrite). Edits made to the scripts survive regeneration.
3. **Track file discovery at runtime.** Code files are found by globbing the per-track subfolder patterns, so we don't hard-code upstream typos into 25 files.
4. **Commands go through `cmd`.** `cmd "<shell>"` prints in guided mode, prints with `[dry-run]` in dry-run, and asks y/N/q before `eval` in execute mode. `say` prints prose. `pause` waits only in guided/execute mode.
5. **Steps (default progression):** 1 Overview · 2 Gather parts · 3 Board & wiring check · 4 Open the code · 5 Read the code (concept prompts) · 6 Prepare workspace (`./tmp/work/<slug>`) · 7 Load onto the board (per track) · 8 Run & observe · 9 Challenges · 10 Reflect & notes.
6. **bash 3.2 compatible.** No associative arrays, no `mapfile`, so it runs on stock macOS.

## Risks / Trade-offs

- [Upstream layout changes] → globbing plus a clear "not found" message. Regenerating against a new catalog is cheap.
- [Execute mode runs `eval` on a command string] → only strings from our scripts go through it, each one needs confirmation, and dry-run is available for review.
- [PicoBricks IDE details unverified against idebook.pdf] → IDE steps are kept generic and flagged for checking against the book.
