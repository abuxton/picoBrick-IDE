#!/usr/bin/env bash
# 21 · Automatic Trash Bin — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/21-automatic-trash-bin.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="21"
ACTIVITY_SLUG="automatic-trash-bin"
ACTIVITY_TITLE="Automatic Trash Bin"
ACTIVITY_DIR="Automatic Trash Bin"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="22-digital-ruler.sh"

ACTIVITY_GOAL="Make a touch-free bin that opens its lid when a hand comes near."
ACTIVITY_EXPECTED="Hold your hand in front of the sensor and the lid opens, then closes again after a short delay."

ACTIVITY_MODULES=(
  "HC-SR04 ultrasonic sensor (trig GP15, echo GP14)"
  "Servo motor (V1: GP21, V2: motor driver)"
)
ACTIVITY_EXTRAS=(
  "Bin with a servo-hinged lid"
  "HC-SR04 sensor"
)
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "What distance opens the lid?"
  "How long does the lid stay open, and where is that set?"
  "What happens to stray echo readings?"
)
ACTIVITY_CHALLENGES=(
  "Keep the lid open while the hand is still there"
  "Add a beep on open"
  "Count uses on the OLED"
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
