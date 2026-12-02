#!/usr/bin/env bash
# 18 · Smart House — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/18-smart-house.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="18"
ACTIVITY_SLUG="smart-house"
ACTIVITY_TITLE="Smart House"
ACTIVITY_DIR="Smart House"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="19-piggy-bank.sh"

ACTIVITY_GOAL="Build a house alarm that arms with a button and sounds on motion or gas detection."
ACTIVITY_EXPECTED="Press the button and after 3 s the red LED lights (armed). Motion makes the LED flash and the buzzer sound. Gas detection gives a separate alarm."

ACTIVITY_MODULES=(
  "PIR motion sensor HC-SR501 (GP14)"
  "MQ-2 gas sensor (GP1)"
  "Buzzer (GP20)"
  "Red LED (GP7)"
  "Push button (GP10)"
)
ACTIVITY_EXTRAS=(
  "Model house"
  "PIR and MQ-2 sensor modules"
)
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "Why wait 3 seconds after arming?"
  "How do the PIR and MQ-2 alarms differ in the code?"
  "How would you disarm without restarting?"
)
ACTIVITY_CHALLENGES=(
  "Add disarm by pressing the button again"
  "Show the alarm state on the OLED"
  "Use different buzzer patterns for motion and for gas"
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
