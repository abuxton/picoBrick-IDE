# PicoBricks learning walkthroughs (do-nothing scripts)

[![Bash 3.2+](https://img.shields.io/badge/bash-3.2%2B-4EAA25?logo=gnubash&logoColor=white)](https://www.gnu.org/software/bash/)
[![Hardware: Raspberry Pi Pico](https://img.shields.io/badge/hardware-Raspberry_Pi_Pico-A22846?logo=raspberrypi&logoColor=white)](https://www.raspberrypi.com/documentation/microcontrollers/pico-series.html)
[![Upstream PicoBricks last commit](https://img.shields.io/github/last-commit/Robotistan/PicoBricks?label=upstream%20PicoBricks)](https://github.com/Robotistan/PicoBricks)
[![Pattern: do-nothing scripting](https://img.shields.io/badge/pattern-do--nothing_scripting-informational)](https://blog.danslimmon.com/2019/07/15/do-nothing-scripting-the-key-to-gradual-automation/)
[![Workflow: OpenSpec](https://img.shields.io/badge/workflow-OpenSpec-blue)](https://github.com/Fission-AI/OpenSpec)

Step-by-step learning material for the [Robotistan/PicoBricks](https://github.com/Robotistan/PicoBricks) activities. Each activity has a **do-nothing script**: it walks you through the activity one step at a time, shows you the commands to run, and waits for you. It never does anything you haven't asked for.

The approach comes from Dan Slimmon's [Do-nothing scripting: the key to gradual automation](https://blog.danslimmon.com/2019/07/15/do-nothing-scripting-the-key-to-gradual-automation/). Every step is a separate bash function, so you can automate any one of them later without touching the rest.

## Quick start

```bash
activities/00-setup.sh --dry-run   # read the whole setup procedure first
activities/00-setup.sh             # then do it, step by step
bin/pb list                        # see all walkthroughs and their tracks
activities/01-blink.sh --dry-run   # preview an activity
activities/01-blink.sh             # work through it
```

Upstream content is read from `./tmp/PicoBricks` (override with `PICOBRICKS_DIR`). The setup walkthrough clones it there if it's missing.

## Modes

| Mode | How | Pauses? | Runs commands? |
|------|-----|---------|----------------|
| **guide** (default) | `activities/NN-x.sh` | yes, Enter to go on, `q` to quit | never: it prints them for you |
| **dry-run / noop** | `--dry-run`, `--noop`, `-n` or `DRY_RUN=1` | no | never: prints `[dry-run] $ …` |
| **execute** | `--execute`, `-x` | yes | only after you answer `y` to each one |

Use dry-run to review a procedure before you start. Guide is the normal mode. Execute is for once you trust a step and want the script to type the command for you.

## Progression controls

```bash
activities/04-thermometer.sh --list           # show the steps
activities/04-thermometer.sh --from 6         # resume at step 6
activities/04-thermometer.sh --only 7         # just "Load the program onto the board"
activities/04-thermometer.sh --track micropython --board v2
bin/pb run thermometer -n -t arduino          # same, through the dispatcher
bin/pb review -t micropython -b v2            # dry-run every activity
```

When you quit with `q`, the script prints the exact command to resume.

- **Tracks**: `ide` (PicoBricks IDE, the default), `micropython`, `microblocks`, `arduino`. If an activity has no code for a track, the script says so and lists the tracks it does have.
- **Board**: `v1` or `v2`, printed on the PicoBricks base. V2 uses the SHTC3 sensor and an I2C motor driver. Where upstream has separate `v1`/`v2` files, the right one is picked for you.

## Each activity's steps

1. Overview: what you'll build, plus the upstream description
2. Gather the parts
3. Board & wiring check
4. Open the code (the right file for your track and board)
5. Read the code: questions to answer before running it
6. Prepare your workspace in `./tmp/work/NN-slug/<track>/`
7. Load the program onto the board (track-specific)
8. Run and observe: expected behaviour and troubleshooting
9. Challenges: extend it in your working copy
10. Reflect and record notes in `./tmp/work/NN-slug/notes.md`

## Reference links

`links.json` holds the PicoBricks reference links: the website, the web IDE, the upstream repo and the e-books. A child link nests under its parent.

```bash
bin/pb browse                 # list the links (opens nothing)
bin/pb browse ide ide-ebook   # open by id…
bin/pb browse 1 3             # …or by number
bin/pb browse --all -n        # preview opening everything (dry-run)
bin/pb browse -f my.json      # use another file (or set PB_LINKS)
```

Each entry needs a unique `id`, a `title` and an `http(s)` `url`, with optional `children`. Other URL schemes are rejected, so a links file can't open local files or apps.

## Layout

```
activities/00-setup.sh        machine + board setup walkthrough
activities/NN-<slug>.sh       one walkthrough per activity (hand-editable)
activities/catalog.tsv        curated content each walkthrough was generated from
lib/do-nothing.sh             framework: modes, args, say/cmd/todo/pause, step runner
lib/steps.sh                  default 10-step progression + per-track instructions
bin/pb                        list / run / steps / review / setup / browse
links.json                    reference links for `bin/pb browse`
tools/generate-activities.sh  catalog → activity scripts (never overwrites without --force)
openspec/                     proposal, spec, design and tasks for this work
tmp/                          upstream checkout, working copies, notes (git-ignored)
```

## Automating a step

That's the point of the pattern. Each activity script has a **Step overrides** block. Redefine the step function there and keep using the helpers, so the modes still work:

```bash
# activities/01-blink.sh: for MicroPython, push and run over mpremote
step_load_code() {
  if [[ "$TRACK" != "micropython" ]]; then
    default_step_load_code          # stock instructions for the other tracks
    return
  fi
  heading "Push and run"
  cmd "mpremote connect auto run $(qp "$(work_code_file)")"
  pause
}
```

Every default step is available as `default_step_<name>` (`overview`, `gather_parts`, `board_wiring`, `open_code`, `read_code`, `prepare_workspace`, `load_code`, `run_observe`, `challenges`, `reflect`). You can also add new steps with `add_step my_func "Title"` before `do_nothing_main`, or build your own list instead of calling `use_default_steps`.

Helper vocabulary:

- `say "text"`: wrapped prose
- `heading "text"`: a sub-heading
- `bullet "text"`: a list item
- `todo "text"`: a manual action that is never automated
- `cmd "shell"`: a command that is shown in guide mode, marked in dry-run, and runs after `y` in execute mode
- `pause`: waits in guide and execute modes, no-op in dry-run
- `qp "$path"` / `q "$value"`: shell-quote a path or value for use inside `cmd`

Rules:

- Build `cmd` strings only from values in these scripts.
- Write only under `./tmp`, never `/tmp`.
- Steps run from the project root.

To add or change curated content, edit `activities/catalog.tsv` and run `tools/generate-activities.sh <slug>`. It skips existing files; use `--force` only if you have no hand edits to keep.

## Notes

- Nothing under `./tmp` is committed (`.gitignore`).
- The PicoBricks IDE steps are generic. Check the exact menu names against the PicoBricks IDE book (`tmp/idebook.pdf`).
- Upstream licences: CC BY-NC-SA 4.0 (content), Apache 2.0 (code). This repo only references upstream files and never copies them into version control.

## References

- https://picobricks.com/
- https://ide.picobricks.com/index.html
- https://github.com/Robotistan/PicoBricks
- https://picobricks.com/pages/ebook-learn-with-picobricks
  - https://picobricks.com/pages/picobricks-ide-e-book-v2
