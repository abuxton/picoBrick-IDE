#!/usr/bin/env bash
# 07 · Show Your Reaction — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/07-show-your-reaction.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="07"
ACTIVITY_SLUG="show-your-reaction"
ACTIVITY_TITLE="Show Your Reaction"
ACTIVITY_DIR="Show Your Reaction"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="08-my-timer.sh"

ACTIVITY_GOAL="Make a reflex game: wait for the LED, press the button as fast as you can, and see your reaction time."
ACTIVITY_EXPECTED="Press to start. After a random 1–5 second wait the LED lights. Press as fast as you can and the OLED shows your time in milliseconds."

ACTIVITY_MODULES=(
  "Push button (GP10)"
  "Red LED (GP7)"
  "OLED display (I2C GP4/GP5)"
)
ACTIVITY_EXTRAS=()
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "Why is the wait random?"
  "How does ticks_ms / ticks_diff measure elapsed time?"
  "What happens if you press before the LED lights?"
)
ACTIVITY_CHALLENGES=(
  "Detect and punish early presses"
  "Keep and display a best score"
  "Run 5 rounds and show the average"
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
