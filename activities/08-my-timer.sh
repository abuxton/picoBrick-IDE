#!/usr/bin/env bash
# 08 · My Timer — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/08-my-timer.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="08"
ACTIVITY_SLUG="my-timer"
ACTIVITY_TITLE="My Timer"
ACTIVITY_DIR="My Timer"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="09-alarm-clock.sh"

ACTIVITY_GOAL="Build a countdown timer: set the minutes with the knob and start or stop with the button."
ACTIVITY_EXPECTED="Turning the pot sets 0–60 minutes on the OLED. Press to start the countdown; press again to stop it and show the time remaining."

ACTIVITY_MODULES=(
  "Potentiometer (GP26)"
  "Push button (GP10)"
  "OLED display (I2C GP4/GP5)"
)
ACTIVITY_EXTRAS=()
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "How is the 0–65535 pot reading scaled to 0–60 minutes?"
  "How are minutes, seconds and milliseconds counted down?"
  "How does the program know whether the timer is running?"
)
ACTIVITY_CHALLENGES=(
  "Sound the buzzer when the time reaches zero"
  "Add a pause and resume option"
  "Use the RGB LED: green running, red finished"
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
