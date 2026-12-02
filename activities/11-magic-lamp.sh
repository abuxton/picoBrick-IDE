#!/usr/bin/env bash
# 11 · Magic Lamp — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/11-magic-lamp.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="11"
ACTIVITY_SLUG="magic-lamp"
ACTIVITY_TITLE="Magic Lamp"
ACTIVITY_DIR="Magic Lamp"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="12-smart-cooler.sh"

ACTIVITY_GOAL="Switch a lamp on and off by clapping, using the sound level sensor."
ACTIVITY_EXPECTED="Clap near the sensor and the LED (or relay) changes state. Clap again and it changes back."

ACTIVITY_MODULES=(
  "Sound level sensor (GP1)"
  "Red LED or relay (GP7)"
)
ACTIVITY_EXTRAS=(
  "Optional: a lamp switched by the relay module (only with adult help for mains devices)"
)
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "Is the sound sensor digital or analog here?"
  "Why calibrate the sensor (trim pot) before writing the code?"
  "How would you stop one clap toggling twice?"
)
ACTIVITY_CHALLENGES=(
  "Add a short ignore period after each clap (debounce)"
  "Require two claps in a row"
  "Drive the relay module instead of the LED"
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
