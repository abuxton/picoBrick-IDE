#!/usr/bin/env bash
# 00 · Setup — do-nothing walkthrough to prepare your machine and board.
#
# Run once before the activities. Same modes as every walkthrough:
#   activities/00-setup.sh            guided (prints, waits, runs nothing)
#   activities/00-setup.sh --dry-run  review everything without pauses
#   activities/00-setup.sh --execute  offer to run each command (asks first)
# shellcheck disable=SC2034  # globals are read by lib/do-nothing.sh
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/do-nothing.sh
source "${HERE}/../lib/do-nothing.sh"
# shellcheck source=../lib/steps.sh
source "${HERE}/../lib/steps.sh"

NEEDS_TRACK=0
NEEDS_UPSTREAM=0

have() { command -v "$1" >/dev/null 2>&1; }
status() { if have "$1"; then printf '      %s✓%s %s\n' "$_G" "$_N" "$1"; else printf '      %s✗%s %s (not found)\n' "$_Y" "$_N" "$1"; fi; }

step_check_tools() {
  heading "What's installed (read-only check)"
  local t
  for t in git python3 mpremote arduino-cli; do status "$t"; done
  say "git and python3 are needed. mpremote is for the MicroPython track, arduino-cli for the Arduino track. The PicoBricks IDE and MicroBlocks tracks only need Chrome or Edge."
  pause
}

step_workspace() {
  heading "Project-local temp space"
  say "All working files live in ./tmp (git-ignored), never in /tmp."
  cmd "mkdir -p tmp/work tmp/downloads"
  cmd "grep -qxF 'tmp/' .gitignore || echo 'tmp/' >> .gitignore"
  pause
}

step_get_upstream() {
  heading "Upstream PicoBricks repository → $(rel "$PICOBRICKS_DIR")"
  if [[ -d "$PICOBRICKS_DIR/.git" ]]; then
    say "Already present. Update it:"
    cmd "git -C $(qp "$PICOBRICKS_DIR") pull --ff-only"
  else
    cmd "git clone --depth 1 $PICOBRICKS_REPO_URL $(qp "$PICOBRICKS_DIR")"
  fi
  pause
}

step_install_tools() {
  heading "Track toolchains (install only what you'll use)"
  say "MicroPython track: mpremote (or the Thonny IDE: https://thonny.org)"
  if have pipx; then cmd "pipx install mpremote"; else cmd "python3 -m pip install --user mpremote"; fi
  say "Arduino track: arduino-cli plus the RP2040 core by Earle Philhower"
  if [[ "$(uname -s)" == "Darwin" ]]; then cmd "brew install arduino-cli"; else todo "Install arduino-cli: https://arduino.github.io/arduino-cli/latest/installation/"; fi
  cmd "arduino-cli core update-index --additional-urls $ARDUINO_RP2040_INDEX"
  cmd "arduino-cli core install rp2040:rp2040 --additional-urls $ARDUINO_RP2040_INDEX"
  say "PicoBricks IDE and MicroBlocks tracks: Chrome or Edge (they use Web Serial)."
  pause
}

step_identify_board() {
  heading "Identify your hardware"
  todo "Read the board revision printed on the PicoBricks base (V1 or V2). Pass it as --board v1|v2"
  todo "Check whether the module is a Pico or a Pico W (W = has a wireless chip, needed for activity 16)"
  say "V2 boards use an SHTC3 temperature sensor and an I2C motor driver; V1 uses DHT11 and drives servos/motors from GPIO. Activities with v1/v2 files pick the right one from --board."
  pause
}

step_firmware() {
  heading "Put the right firmware on the Pico"
  say "Each track uses its own firmware. Switching tracks means re-flashing. You can't brick the Pico: BOOTSEL mode is in ROM."
  bullet "PicoBricks IDE: the IDE offers to install its firmware when you connect"
  bullet "MicroBlocks: the editor offers 'update firmware on board'"
  bullet "Arduino: the first upload is done in BOOTSEL mode"
  bullet "MicroPython: copy a MicroPython UF2 onto the RPI-RP2 drive (below)"
  cmd "$(opener) https://micropython.org/download/RPI_PICO/"
  todo "Download the latest .uf2 (RPI_PICO_W for a Pico W) into tmp/downloads/"
  todo "Hold BOOTSEL, plug in USB, release: an RPI-RP2 drive appears"
  if [[ "$(uname -s)" == "Darwin" ]]; then
    cmd "cp tmp/downloads/*.uf2 /Volumes/RPI-RP2/"
  else
    todo "Copy the .uf2 onto the RPI-RP2 drive"
  fi
  say "If the board is stuck in a bad state, flash the upstream flash_nuke.uf2 first to wipe it:"
  cmd "ls $(qp "$PICOBRICKS_DIR/Bootloader")"
  pause
}

step_smoke_test() {
  heading "Smoke test the connection (MicroPython)"
  cmd "mpremote connect list"
  cmd "mpremote connect auto exec \"import sys; print(sys.implementation)\""
  say "Optional: restore the factory demo that shipped on the board:"
  cmd "ls $(qp "$PICOBRICKS_DIR/Software/Pre-Installed Code")"
  pause
}

step_next() {
  heading "You're ready"
  say "List the activities and start with the first one:"
  cmd "bin/pb list"
  cmd "activities/01-blink.sh --dry-run"
  cmd "activities/01-blink.sh"
  pause
}

add_step step_check_tools    "Check installed tools"
add_step step_workspace      "Create the ./tmp workspace"
add_step step_get_upstream   "Get the upstream PicoBricks repo"
add_step step_install_tools  "Install track toolchains"
add_step step_identify_board "Identify your board"
add_step step_firmware       "Flash firmware"
add_step step_smoke_test     "Smoke test the connection"
add_step step_next           "Next steps"

do_nothing_main "00 · Setup" "$@"
