#!/usr/bin/env bash
# 02 · Action-Reaction — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/02-action-reaction.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="02"
ACTIVITY_SLUG="action-reaction"
ACTIVITY_TITLE="Action-Reaction"
ACTIVITY_DIR="Action-Reaction"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="03-autonomous-lighting.sh"

ACTIVITY_GOAL="Read the push button and turn the LED on while it is pressed: your first input-to-output program."
ACTIVITY_EXPECTED="While you hold the button the red LED is on. When you let go it turns off."

ACTIVITY_MODULES=(
  "Push button (GP10)"
  "Red LED (GP7)"
)
ACTIVITY_EXTRAS=()
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "How does the program read the button: what value means pressed?"
  "Why does the button use a pull-down resistor (PULL_DOWN)?"
  "What happens if you remove the else branch?"
)
ACTIVITY_CHALLENGES=(
  "Invert it: LED on when the button is NOT pressed"
  "Make each press toggle the LED (press on, press off)"
  "Count presses and print the count"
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
