#!/usr/bin/env bash
# 06 · Dominate the Rhythm — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/06-dominate-the-rhythm.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="06"
ACTIVITY_SLUG="dominate-the-rhythm"
ACTIVITY_TITLE="Dominate the Rhythm"
ACTIVITY_DIR="Dominate the Rhythm"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="07-show-your-reaction.sh"

ACTIVITY_GOAL="Play a melody on the buzzer when the button is pressed, with the potentiometer controlling the tempo."
ACTIVITY_EXPECTED="Press the button and the tune plays. Turn the pot and the rhythm speeds up or slows down. The OLED shows the title."

ACTIVITY_MODULES=(
  "Buzzer (GP20, PWM)"
  "Push button (GP10)"
  "Potentiometer (GP26)"
  "OLED display (I2C GP4/GP5)"
)
ACTIVITY_EXTRAS=()
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "How are notes stored (name → frequency)?"
  "How do the two lists mysong and noteTime work together?"
  "What does the button interrupt (irq) do, and why use one?"
)
ACTIVITY_CHALLENGES=(
  "Write your own tune"
  "Add a second button press to stop playback"
  "Show the current note on the OLED"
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
