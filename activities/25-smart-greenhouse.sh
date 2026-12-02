#!/usr/bin/env bash
# 25 · Smart Greenhouse — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/25-smart-greenhouse.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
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
ACTIVITY_NUM="25"
ACTIVITY_SLUG="smart-greenhouse"
ACTIVITY_TITLE="Smart Greenhouse"
ACTIVITY_DIR="Smart Greenhouse"   # under ${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT=""

ACTIVITY_GOAL="Build a greenhouse you monitor and water from a phone web page, over WiFi."
ACTIVITY_EXPECTED="The board serves a web page (ESP8266 or Pico W). From a phone on the same network you see temperature, humidity and soil moisture, and can run the pump."

ACTIVITY_MODULES=(
  "Soil moisture sensor"
  "Temperature/humidity sensor (DHT11 V1 / SHTC3 V2)"
  "Water pump via motor driver"
  "OLED"
  "RGB LED"
)
ACTIVITY_EXTRAS=(
  "Greenhouse model"
  "Submersible pump and hose"
  "Soil moisture sensor"
  "ESP8266 WiFi module or Pico W"
)
ACTIVITY_PY_LIBS=()
ACTIVITY_CONCEPTS=(
  "How does the board join WiFi and serve a page?"
  "Which reading decides that the soil is dry?"
  "Which file matches your hardware (button, Pico W, V1/V2)?"
)
ACTIVITY_CHALLENGES=(
  "Water automatically when the soil is dry"
  "Add a log of readings"
  "Add an alert colour on the RGB LED"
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
