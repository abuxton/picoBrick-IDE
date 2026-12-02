#!/usr/bin/env bash
# 15 · Night and Day — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/15-night-and-day.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
# shellcheck disable=SC2034  # metadata is read by lib/steps.sh
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/do-nothing.sh
source "${HERE}/../lib/do-nothing.sh"
# shellcheck source=../lib/steps.sh
source "${HERE}/../lib/steps.sh"

# ------------------------------------------------------------------------------
# Activity metadata
# ------------------------------------------------------------------------------
ACTIVITY_NUM="15"
ACTIVITY_SLUG="night-and-day"
ACTIVITY_TITLE="Night and Day"
ACTIVITY_DIR="Night and Day"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="16-voice-controlled-robot-car.sh"

ACTIVITY_GOAL="A reaction game: cover the sensor for NIGHT and uncover it for DAY before time runs out."
ACTIVITY_EXPECTED="Press to start. The OLED shows NIGHT or DAY at random. React within 2 s to score 10 points. A wrong move ends the game with a tone."

ACTIVITY_MODULES=(
  "LDR light sensor (GP27)"
  "Push button (GP10)"
  "Buzzer (GP20)"
  "OLED display (I2C GP4/GP5)"
)
ACTIVITY_EXTRAS=()
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "How is NIGHT or DAY chosen at random?"
  "What LDR value counts as covered?"
  "How is the 2-second window enforced?"
)
ACTIVITY_CHALLENGES=(
  "Shorten the window as the score rises"
  "Add a high score"
  "Add a third word (e.g. DUSK, half-covered)"
)

# ------------------------------------------------------------------------------
# Step overrides — redefine any step_* function from lib/steps.sh here.
# Example (automating the workspace copy, still respecting the run mode):
#
#   step_prepare_workspace() {
#     cmd "mkdir -p $(q "$(dirname "$(work_code_file)")")"
#     cmd "cp -n $(q "$(code_file)") $(q "$(work_code_file)")"
#     pause
#   }
# ------------------------------------------------------------------------------

# ------------------------------------------------------------------------------
# Main
# ------------------------------------------------------------------------------
use_default_steps
do_nothing_main "${ACTIVITY_NUM} · ${ACTIVITY_TITLE}" "$@"
