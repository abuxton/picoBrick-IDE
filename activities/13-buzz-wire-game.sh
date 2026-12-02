#!/usr/bin/env bash
# 13 · Buzz Wire Game — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/13-buzz-wire-game.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="13"
ACTIVITY_SLUG="buzz-wire-game"
ACTIVITY_TITLE="Buzz Wire Game"
ACTIVITY_DIR="Buzz Wire Game"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="14-dinosaur-game.sh"

ACTIVITY_GOAL="Make the classic steady-hand game: guide a loop along a wire without touching it."
ACTIVITY_EXPECTED="Press the button to start. If the loop touches the wire the buzzer and LED go off and the OLED shows GAME OVER with your time."

ACTIVITY_MODULES=(
  "Push button (GP10)"
  "Red LED (GP7)"
  "Buzzer (GP20)"
  "OLED display (I2C GP4/GP5)"
)
ACTIVITY_EXTRAS=(
  "2 male-male jumper wires"
  "~15 cm bendable bare conductor wire (shaped into a path)"
  "Small loop/handle connected to GP1"
)
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "How does touching the wire complete a circuit that the Pico can detect?"
  "Which pin supplies or senses the signal?"
  "How is the game time measured?"
)
ACTIVITY_CHALLENGES=(
  "Add three lives"
  "Keep a best time"
  "Make the buzzer pitch rise the longer you survive"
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
