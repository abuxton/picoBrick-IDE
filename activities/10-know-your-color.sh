#!/usr/bin/env bash
# 10 · Know Your Color — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/10-know-your-color.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="10"
ACTIVITY_SLUG="know-your-color"
ACTIVITY_TITLE="Know Your Color"
ACTIVITY_DIR="Know Your Color"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="11-magic-lamp.sh"

ACTIVITY_GOAL="A Stroop-style attention game: press the button only when the colour name on screen matches the LED colour."
ACTIVITY_EXPECTED="The OLED shows a colour word and the RGB LED shows a colour. Press when they match to score points. The score appears at the end."

ACTIVITY_MODULES=(
  "RGB LED (GP6)"
  "Push button (GP10)"
  "OLED display (I2C GP4/GP5)"
)
ACTIVITY_EXTRAS=()
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "How does urandom choose the colour?"
  "What does the second thread (_thread) do?"
  "How is a correct press scored?"
)
ACTIVITY_CHALLENGES=(
  "Make rounds get faster as the score rises"
  "Add more colours (yellow, purple)"
  "Subtract points for wrong presses"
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
