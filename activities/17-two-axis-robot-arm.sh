#!/usr/bin/env bash
# 17 · Two Axis Robot Arm — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/17-two-axis-robot-arm.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="17"
ACTIVITY_SLUG="two-axis-robot-arm"
ACTIVITY_TITLE="Two Axis Robot Arm"
ACTIVITY_DIR="Two Axis Robot Arm"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="18-smart-house.sh"

ACTIVITY_GOAL="Build a robot arm that notices an object on the LDR, grips it and lifts it."
ACTIVITY_EXPECTED="Place an object on the LDR: the LED goes red, the arm lowers and closes the gripper, beeps, then lifts and the LED turns green."

ACTIVITY_MODULES=(
  "2 servo motors (motor driver / GP21-22)"
  "LDR light sensor (GP27)"
  "Buzzer (GP20)"
  "RGB LED (GP6)"
)
ACTIVITY_EXTRAS=(
  "Two-axis robot arm kit with gripper"
)
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "Why set the servos to 0° before assembling the arm?"
  "How does the code slow servo movement down?"
  "What sequence of angles makes the pick-up?"
)
ACTIVITY_CHALLENGES=(
  "Make the arm put the object back down"
  "Change the speed of the movements"
  "Add a button to trigger the pick-up manually"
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
