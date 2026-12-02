#!/usr/bin/env bash
# 14 · Dinosaur Game — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/14-dinosaur-game.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="14"
ACTIVITY_SLUG="dinosaur-game"
ACTIVITY_TITLE="Dinosaur Game"
ACTIVITY_DIR="Dinosaur Game"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="15-night-and-day.sh"

ACTIVITY_GOAL="Let PicoBricks play the browser's offline dinosaur game: the LDR sees obstacles and a servo presses jump."
ACTIVITY_EXPECTED="With the LDR taped in front of the dinosaur, each dark obstacle makes the servo tap the space bar and the dinosaur jumps."

ACTIVITY_MODULES=(
  "LDR light sensor (GP27)"
  "Servo motor (V1: GP21 PWM, V2: motor driver servo 1)"
)
ACTIVITY_EXTRAS=(
  "Servo arm positioned to press the space bar"
  "Tape to fix the LDR on the screen"
)
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "Why does a dark cactus on a white screen change the LDR reading?"
  "What threshold triggers a jump, and how do you pick it?"
  "Why wait after each jump?"
)
ACTIVITY_CHALLENGES=(
  "Tune the threshold and timings for your screen brightness"
  "Count jumps and show them on the OLED"
  "Handle night mode (inverted colours)"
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
