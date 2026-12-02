#!/usr/bin/env bash
# 01 · Blink — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/01-blink.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="01"
ACTIVITY_SLUG="blink"
ACTIVITY_TITLE="Blink"
ACTIVITY_DIR="Blink"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="02-action-reaction.sh"

ACTIVITY_GOAL="Make the red LED on PicoBricks blink on and off forever. This is the physical-computing Hello World."
ACTIVITY_EXPECTED="The red LED turns on for half a second, then off for half a second, repeating until you stop the program."

ACTIVITY_MODULES=(
  "Red LED (GP7)"
)
ACTIVITY_EXTRAS=()
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "Which pin is the LED on, and how does the code mark it as an output?"
  "What does the forever / while True loop do?"
  "Where is the half-second delay? What unit is it in?"
)
ACTIVITY_CHALLENGES=(
  "Make it blink twice as fast"
  "Make an SOS pattern (3 short, 3 long, 3 short)"
  "Use the RGB LED (GP6, WS2812) instead of the red LED"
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
