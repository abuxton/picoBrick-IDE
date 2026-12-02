#!/usr/bin/env bash
# 20 · NFC (RFID) Smart Door — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/20-nfc-smart-door.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="20"
ACTIVITY_SLUG="nfc-smart-door"
ACTIVITY_TITLE="NFC (RFID) Smart Door"
ACTIVITY_DIR="NFC Smart Door"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="21-automatic-trash-bin.sh"

ACTIVITY_GOAL="Build a door that opens only for the homeowner's RFID card."
ACTIVITY_EXPECTED="Show a card: the buzzer beeps. The right card turns the LED green and opens the door for 3 seconds. Any other card turns it red with a different tone."

ACTIVITY_MODULES=(
  "MFRC522 RFID reader (SPI)"
  "Servo motor"
  "RGB LED (GP6)"
  "Buzzer (GP20)"
)
ACTIVITY_EXTRAS=(
  "Model house with servo-driven door"
  "MFRC522 reader"
  "13.56 MHz cards or tags"
)
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "How do you find your card's serial number to put in the homeowner variable?"
  "How is the door angle controlled?"
  "What is SPI, and which pins does the reader use?"
)
ACTIVITY_CHALLENGES=(
  "Allow a list of several cards"
  "Lock out after 3 wrong attempts"
  "Log each access to the OLED"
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
