#!/usr/bin/env bash
# 16 · Voice Controlled Robot Car — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/16-voice-controlled-robot-car.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="16"
ACTIVITY_SLUG="voice-controlled-robot-car"
ACTIVITY_TITLE="Voice Controlled Robot Car"
ACTIVITY_DIR="Voice Controlled Robot Car"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="17-two-axis-robot-arm.sh"

ACTIVITY_GOAL="Build the 2WD robot car and drive it with voice commands sent from a phone over Bluetooth."
ACTIVITY_EXPECTED="The car advertises as PB_Car. Connect with the phone app and say commands such as forward, back, left, right, stop; the car moves and the OLED shows the command."

ACTIVITY_MODULES=(
  "Motor driver with 2 DC motors"
  "OLED display"
  "RGB LED"
  "IR receiver"
)
ACTIVITY_EXTRAS=(
  "2WD robot car kit"
  "Raspberry Pi Pico W (for Bluetooth LE)"
  "Batteries"
  "Phone with the PicoBricks Go app"
)
ACTIVITY_PY_LIBS=(
  "PicoBricksGo App/MicroPython/ble_simple_peripheral.py"
  "PicoBricksGo App/MicroPython/ble_advertising.py"
)
ACTIVITY_CONCEPTS=(
  "How does the code receive Bluetooth LE data (on_write callback)?"
  "How are text commands mapped to motor actions?"
  "Why does the code remember the last command?"
)
ACTIVITY_CHALLENGES=(
  "Add a new command (e.g. spin or dance)"
  "Add speed control words (fast, slow)"
  "Flash the RGB LED a different colour per command"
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
