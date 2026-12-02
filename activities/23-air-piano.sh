#!/usr/bin/env bash
# 23 · Air Piano — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/23-air-piano.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="23"
ACTIVITY_SLUG="air-piano"
ACTIVITY_TITLE="Air Piano"
ACTIVITY_DIR="Air Piano"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="24-maze-solver-robot.sh"

ACTIVITY_GOAL="Play 8 notes in the air: hand distance from the ultrasonic sensor picks the note."
ACTIVITY_EXPECTED="Move your hand nearer and further from the sensor and the buzzer plays different notes. The OLED shows the distance and the note."

ACTIVITY_MODULES=(
  "HC-SR04 ultrasonic sensor (trig GP15, echo GP14)"
  "Buzzer (GP20)"
  "OLED display"
)
ACTIVITY_EXTRAS=(
  "HC-SR04 sensor"
)
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "How are distance ranges mapped to notes?"
  "What frequency does each note use?"
  "Why might notes jitter, and how could you smooth them?"
)
ACTIVITY_CHALLENGES=(
  "Add more notes or a different scale"
  "Hold a note only while the hand is still"
  "Record and replay a tune"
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
