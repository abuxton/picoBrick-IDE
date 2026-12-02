## ADDED Requirements

### Requirement: One walkthrough per activity
The project SHALL provide one executable bash script per upstream activity in `activities/`, named `NN-<slug>.sh`, where `NN` follows the upstream "easy to difficult" order.

#### Scenario: Listing walkthroughs
- **WHEN** the operator runs `bin/pb list`
- **THEN** every activity is listed with its number, slug, title and available tracks

### Requirement: Do-nothing guided mode
By default a walkthrough SHALL print each step's instructions and the commands to run, and wait for the operator to press Enter before continuing. It SHALL NOT execute any command.

#### Scenario: Default run
- **WHEN** the operator runs `activities/01-blink.sh`
- **THEN** each step prints a heading, instructions and suggested commands, then pauses for Enter
- **AND** no command is executed and no file is changed

### Requirement: Dry-run / noop mode
A walkthrough SHALL accept `--dry-run` (alias `--noop`, or env `DRY_RUN=1`). In this mode it prints every step without pausing and executes nothing, so the whole procedure can be reviewed.

#### Scenario: Reviewing a walkthrough
- **WHEN** the operator runs `activities/01-blink.sh --dry-run`
- **THEN** all steps print in order without prompting
- **AND** commands are shown prefixed with `[dry-run]` and are not run

### Requirement: Opt-in execute mode
A walkthrough SHALL accept `--execute`. In this mode, a step whose command has been automated offers to run it and requires per-command confirmation (`y`/`N`/`q`). Manual-only steps behave as in guided mode.

#### Scenario: Confirming an automated command
- **WHEN** a step offers `cp` of the activity code into `./tmp/work/<slug>` in execute mode
- **AND** the operator answers `N`
- **THEN** the command is skipped and the walkthrough continues

### Requirement: Stepped progression controls
A walkthrough SHALL support `--list` (print step names), `--from N` (start at step N) and `--only N` (run a single step).

#### Scenario: Resuming
- **WHEN** the operator runs `activities/05-graphic-monitor.sh --from 6`
- **THEN** steps 1–5 are skipped and the walkthrough begins at step 6

### Requirement: Track and board selection
A walkthrough SHALL accept `--track ide|micropython|microblocks|arduino` and `--board v1|v2`. If a track is not given in guided mode, it SHALL prompt the operator, defaulting to `ide`. If the activity has no code for the chosen track, it SHALL say so and list the tracks that exist.

#### Scenario: Missing track
- **WHEN** the operator runs the Voice Controlled Robot Car walkthrough with `--track arduino`
- **THEN** the walkthrough reports that only `micropython` is available and exits non-zero

### Requirement: Temporary files confined to ./tmp
All working files (code copies, notes, downloads) SHALL be written under `./tmp` in the project. Nothing SHALL be written to `/tmp`. `./tmp` SHALL be ignored by git.

#### Scenario: Workspace location
- **WHEN** a walkthrough prepares a working copy in execute mode
- **THEN** files are placed in `./tmp/work/<slug>/`

### Requirement: Upstream location is configurable
Walkthroughs SHALL read upstream content from `PICOBRICKS_DIR`, defaulting to `./tmp/PicoBricks`. If it is missing, they SHALL fail early with instructions to run the setup walkthrough.

#### Scenario: Upstream missing
- **WHEN** `./tmp/PicoBricks` does not exist and no override is set
- **THEN** the walkthrough prints how to clone upstream and exits non-zero (dry-run still prints all steps)
