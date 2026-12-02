## Why

The upstream PicoBricks repo has 25 activities, each in up to four languages (PicoBricks IDE, MicroBlocks, MicroPython, Arduino). There is no guided path through them. A learner has to work out the tooling, the board setup and the order of steps alone. We want learning material that walks a person through each activity one step at a time. Each step should start out manual, and any step can later be replaced with automation without rewriting the walkthrough: the do-nothing scripting pattern.

## What Changes

- Add a shared bash framework (`lib/do-nothing.sh`) with run modes: guided (default), dry-run/noop, and opt-in execute. It also supports step listing, resuming from a step, and track/board selection.
- Add reusable step library (`lib/steps.sh`) with the common learning progression and track-specific load/run instructions.
- Add one walkthrough script per upstream activity under `activities/`, generated from a curated catalog and committed so each can be hand-edited and gradually automated.
- Add a workspace setup walkthrough (`activities/00-setup.sh`) covering upstream checkout into `./tmp`, toolchains, and board firmware.
- Add a dispatcher `bin/pb` to list and launch walkthroughs.
- Add a `.gitignore` that excludes `./tmp` (upstream checkout, working copies, learner notes).

## Capabilities

### New Capabilities
- `activity-walkthroughs`: Per-activity do-nothing walkthrough scripts with guided, dry-run and execute modes, stepped progression, and safe use of `./tmp` for all working files.

### Modified Capabilities
- (none)

## Impact

- New files only: `bin/`, `lib/`, `activities/`, `tools/`, `README.md`, `.gitignore`.
- Runtime dependency: bash ≥ 3.2 (macOS default). Optional tools (`mpremote`, `arduino-cli`, a browser) are only needed in execute mode or by the learner.
- Reads from upstream at `./tmp/PicoBricks` (override with `PICOBRICKS_DIR`). Never writes outside `./tmp`.
