#!/usr/bin/env bash
# 05 · Graphic Monitor — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/05-graphic-monitor.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="05"
ACTIVITY_SLUG="graphic-monitor"
ACTIVITY_TITLE="Graphic Monitor"
ACTIVITY_DIR="Graphic Monitor"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="06-dominate-the-rhythm.sh"

ACTIVITY_GOAL="Use the potentiometer to dim and brighten the LED with PWM, and plot the values as a live graph."
ACTIVITY_EXPECTED="Turning the knob smoothly changes the LED brightness. The values stream to the serial console; plot them in the IDE, Thonny or MicroBlocks graph."

ACTIVITY_MODULES=(
  "Potentiometer (GP26, analog)"
  "Red LED (GP7, PWM)"
)
ACTIVITY_EXTRAS=()
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "What is PWM, and what does duty_u16 control?"
  "Why does the pot value map straight onto the duty cycle?"
  "What is the PWM frequency set to?"
)
ACTIVITY_CHALLENGES=(
  "Reverse the knob direction"
  "Map the knob to buzzer pitch instead of brightness"
  "Show the value as a bar graph on the OLED"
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
