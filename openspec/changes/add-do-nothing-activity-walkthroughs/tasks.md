## 1. Project setup

- [x] 1.1 Add `.gitignore` excluding `tmp/`
- [x] 1.2 Initialise OpenSpec with project context

## 2. Framework

- [x] 2.1 Implement `lib/do-nothing.sh` (modes, arg parsing, `say`/`cmd`/`pause`, step runner)
- [x] 2.2 Implement `lib/steps.sh` default progression and per-track load/run steps
- [x] 2.3 Implement upstream/track discovery helpers

## 3. Content

- [x] 3.1 Author `activities/catalog.tsv` for all 25 activities (modules, goal, expected behaviour, concepts, challenges)
- [x] 3.2 Implement `tools/generate-activities.sh` (no-clobber unless `--force`)
- [x] 3.3 Generate `activities/NN-*.sh` and `activities/00-setup.sh`
- [x] 3.4 Implement `bin/pb` dispatcher (list, run, dry-run all)

## 4. Docs & verification

- [x] 4.1 Write `README.md` (approach, modes, how to automate a step)
- [x] 4.2 `bash -n` all scripts; shellcheck if available
- [x] 4.3 Dry-run every activity end-to-end; test --list/--from/--only/missing track/missing upstream
