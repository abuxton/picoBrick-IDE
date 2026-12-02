#!/usr/bin/env bash
# 19 · Piggy Bank — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/19-piggy-bank.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="19"
ACTIVITY_SLUG="piggy-bank"
ACTIVITY_TITLE="Piggy Bank"
ACTIVITY_DIR="Piggy Bank"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="20-nfc-smart-door.sh"

ACTIVITY_GOAL="Make a piggy bank that senses a coin in its hopper and sweeps it inside with a servo arm."
ACTIVITY_EXPECTED="Place a coin or note in the hopper: the distance drops, the servo arm lifts and drops it in, then returns."

ACTIVITY_MODULES=(
  "HC-SR04 ultrasonic sensor (trig GP15, echo GP14)"
  "Servo motor (V1: GP21, V2: motor driver)"
)
ACTIVITY_EXTRAS=(
  "Piggy bank model with hopper and arm"
  "HC-SR04 sensor"
)
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "How does the HC-SR04 measure distance (trigger pulse, echo time)?"
  "What distance triggers the arm?"
  "Why does the V2 code use the I2C motor driver for the servo?"
)
ACTIVITY_CHALLENGES=(
  "Count deposits and show the total on the OLED"
  "Play a thank-you tone"
  "Ignore readings that are out of range"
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
