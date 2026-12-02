#!/usr/bin/env bash
# 04 · Thermometer — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/04-thermometer.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="04"
ACTIVITY_SLUG="thermometer"
ACTIVITY_TITLE="Thermometer"
ACTIVITY_DIR="Thermometer"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="05-graphic-monitor.sh"

ACTIVITY_GOAL="Measure the ambient temperature and show it on the OLED screen."
ACTIVITY_EXPECTED="The OLED shows the current temperature and updates every few seconds. Breathe on the sensor and the value rises."

ACTIVITY_MODULES=(
  "Temperature sensor: DHT11 (V1, GP11) or SHTC3 (V2, I2C)"
  "OLED display (I2C GP4/GP5)"
)
ACTIVITY_EXTRAS=()
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "What is I2C, and which two pins carry it?"
  "Which sensor does your board revision have, and which file matches it?"
  "How does the code turn a number into text for the screen?"
)
ACTIVITY_CHALLENGES=(
  "Show humidity too"
  "Show Fahrenheit alongside Celsius"
  "Light the RGB LED red above 28°C and blue below 18°C"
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
