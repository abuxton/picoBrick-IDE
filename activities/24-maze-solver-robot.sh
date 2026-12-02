#!/usr/bin/env bash
# 24 · Maze Solver Robot — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/24-maze-solver-robot.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="24"
ACTIVITY_SLUG="maze-solver-robot"
ACTIVITY_TITLE="Maze Solver Robot"
ACTIVITY_DIR="Maze Solver Robot"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="25-smart-greenhouse.sh"

ACTIVITY_GOAL="Program the robot car to find its way through a maze using the distance sensor."
ACTIVITY_EXPECTED="The car drives forward until something is within 5 cm, turns right and checks, otherwise turns left, and keeps going until it is out."

ACTIVITY_MODULES=(
  "HC-SR04 ultrasonic sensor (trig GP15, echo GP14)"
  "Motor driver with 2 DC motors"
)
ACTIVITY_EXTRAS=(
  "2WD robot car kit"
  "Batteries"
  "A maze made of boxes or card"
)
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "Describe the turn-right-then-left decision as a flowchart"
  "Why 5 cm?"
  "How long does a 90° turn take, and how is it timed?"
)
ACTIVITY_CHALLENGES=(
  "Tune turn timing for your floor surface"
  "Implement the left-hand rule"
  "Show the moves on the OLED"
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
