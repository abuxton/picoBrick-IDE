#!/usr/bin/env bash
# 03 · Autonomous Lighting — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/03-autonomous-lighting.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="03"
ACTIVITY_SLUG="autonomous-lighting"
ACTIVITY_TITLE="Autonomous Lighting"
ACTIVITY_DIR="Autonomous Lighting"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="04-thermometer.sh"

ACTIVITY_GOAL="Build a light that switches itself on when the room gets dark, using the LDR light sensor."
ACTIVITY_EXPECTED="Cover the LDR (dark) and the RGB LED cycles through red, green and blue. In bright light it stays off. MicroPython prints the raw sensor value."

ACTIVITY_MODULES=(
  "LDR light sensor (GP27, analog)"
  "RGB LED (GP6, WS2812)"
)
ACTIVITY_EXTRAS=()
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "What range of numbers does read_u16() return?"
  "What is the threshold value, and why that number?"
  "How is an RGB colour written as three numbers?"
)
ACTIVITY_CHALLENGES=(
  "Print readings and choose a better threshold for your room"
  "Fade the brightness with the light level instead of switching on and off"
  "Add a delay so it doesn't flicker near the threshold (hysteresis)"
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
