#!/usr/bin/env bash
# 22 · Digital Ruler — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/22-digital-ruler.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="22"
ACTIVITY_SLUG="digital-ruler"
ACTIVITY_TITLE="Digital Ruler"
ACTIVITY_DIR="Digital Ruler"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="23-air-piano.sh"

ACTIVITY_GOAL="Build a digital ruler that measures distance with ultrasound when you press the button."
ACTIVITY_EXPECTED="Press the button: the LED lights while it takes 20 readings, then the OLED shows the average distance in cm."

ACTIVITY_MODULES=(
  "HC-SR04 ultrasonic sensor (trig GP15, echo GP14)"
  "Push button (GP10)"
  "Red LED (GP7)"
  "Buzzer (GP20)"
  "OLED display"
)
ACTIVITY_EXTRAS=(
  "HC-SR04 sensor"
)
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "Why multiply the echo time by 0.0343 and divide by 2?"
  "Why average 20 readings?"
  "What is the +1 correction for?"
)
ACTIVITY_CHALLENGES=(
  "Add an inches mode toggled by a long press"
  "Beep faster as an object gets closer (parking sensor)"
  "Calibrate against a real ruler"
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
