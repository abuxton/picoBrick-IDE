#!/usr/bin/env bash
# 12 · Smart Cooler — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/12-smart-cooler.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="12"
ACTIVITY_SLUG="smart-cooler"
ACTIVITY_TITLE="Smart Cooler"
ACTIVITY_DIR="Smart Cooler"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="13-buzz-wire-game.sh"

ACTIVITY_GOAL="Make a fan that switches on automatically when the temperature passes a limit."
ACTIVITY_EXPECTED="Below LIMIT_TEMPERATURE the motor is off. At or above it the fan spins. Warm the sensor with your hand to test it."

ACTIVITY_MODULES=(
  "Temperature sensor: DHT11 (V1) or SHTC3 (V2)"
  "DC motor with fan propeller (motor driver)"
  "OLED display"
)
ACTIVITY_EXTRAS=(
  "DC motor + propeller"
)
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "Where is the temperature limit defined?"
  "How does motor.dc() set the direction and speed?"
  "Why might the fan flick on and off near the limit?"
)
ACTIVITY_CHALLENGES=(
  "Set the limit to a few degrees above room temperature"
  "Make the speed rise with temperature"
  "Add hysteresis: on at limit, off at limit − 2"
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
