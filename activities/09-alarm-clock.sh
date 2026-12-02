#!/usr/bin/env bash
# 09 · Alarm Clock — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/09-alarm-clock.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="09"
ACTIVITY_SLUG="alarm-clock"
ACTIVITY_TITLE="Alarm Clock"
ACTIVITY_DIR="Alarm Clock"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="10-know-your-color.sh"

ACTIVITY_GOAL="Make a daylight alarm: say good night in the dark, and wake up with sound and light when it gets bright."
ACTIVITY_EXPECTED="In darkness the OLED says good night. When light hits the LDR the buzzer sounds, the RGB LED glows white and the OLED says good morning until you press the button."

ACTIVITY_MODULES=(
  "LDR light sensor (GP27)"
  "Buzzer (GP20)"
  "Push button (GP10)"
  "RGB LED (GP6)"
  "OLED display (I2C GP4/GP5)"
)
ACTIVITY_EXTRAS=()
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "Which LDR value counts as night?"
  "How does the program move from night to morning (state)?"
  "What stops the alarm?"
)
ACTIVITY_CHALLENGES=(
  "Add a snooze: the button silences it for 10 seconds, then it rings again"
  "Make the alarm melody more pleasant"
  "Show how long you slept"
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
