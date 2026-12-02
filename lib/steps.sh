#!/usr/bin/env bash
# lib/steps.sh — the default learning progression for a PicoBricks activity.
#
# Each default_step_* function is a do-nothing step: it prints, it waits.
# Activities run step_* wrappers; to automate or customise a step for one
# activity, redefine step_<name> in that activity's script (after sourcing this
# file). Call default_step_<name> inside it to fall back to the stock step.
#
# Expected activity metadata (set by activities/NN-*.sh):
#   ACTIVITY_NUM ACTIVITY_SLUG ACTIVITY_TITLE ACTIVITY_DIR
#   ACTIVITY_GOAL ACTIVITY_EXPECTED
#   ACTIVITY_MODULES=() ACTIVITY_EXTRAS=() ACTIVITY_CONCEPTS=() ACTIVITY_CHALLENGES=()
#   ACTIVITY_PY_LIBS=()  (extra upstream .py files the MicroPython code imports)
#   ACTIVITY_NEXT (optional: next walkthrough script name)
# shellcheck disable=SC2034

if [[ -n "${_PB_STEPS_LOADED:-}" ]]; then return 0; fi
_PB_STEPS_LOADED=1

PB_IDE_URL="${PB_IDE_URL:-https://ide.picobricks.com}"
MICROBLOCKS_URL="${MICROBLOCKS_URL:-https://microblocks.fun/run/microblocks.html}"
ARDUINO_RP2040_INDEX="https://github.com/earlephilhower/arduino-pico/releases/download/global/package_rp2040_index.json"
PB_LIB_FILE="Software/Pre-Installed Code/picobricks.py"

# Safe array expansion under `set -u` on bash 3.2: ${arr[@]+"${arr[@]}"}

work_dir()   { printf '%s/work/%s-%s' "$PB_TMP" "$ACTIVITY_NUM" "$ACTIVITY_SLUG"; }
track_work() { printf '%s/%s' "$(work_dir)" "$TRACK"; }
notes_file() { printf '%s/notes.md' "$(work_dir)"; }

# The code file for this run, or a placeholder in dry-run without upstream
code_file() {
  local f; f="$(preferred_file)"
  if [[ -n "$f" ]]; then printf '%s' "$f"
  else printf '%s/<%s-file>.%s' "$(activity_path)" "$TRACK" "$(track_ext "$TRACK")"; fi
}

# uses_pb_lib — does the chosen MicroPython file import the picobricks library?
uses_pb_lib() {
  local f; f="$(preferred_file)"
  [[ -z "$f" ]] && return 0          # unknown (no upstream): show the step anyway
  grep -q 'picobricks' "$f"
}

# Copy of the code file in the workspace
work_code_file() {
  local f; f="$(basename "$(code_file)")"
  if [[ "$TRACK" == "arduino" ]]; then
    # arduino-cli needs <dir>/<dir>.ino
    local stem="${f%.ino}"
    printf '%s/%s/%s.ino' "$(track_work)" "$stem" "$stem"
  else
    printf '%s/%s' "$(track_work)" "$f"
  fi
}

readme_excerpt() {
  [[ "$UPSTREAM_OK" == "1" ]] || { say "(upstream README not available in this run)"; return 0; }
  local readme; readme="$(activity_path)/README.md"
  [[ -f "$readme" ]] || return 0
  awk '/^## .*Project Details/{f=1;next} /^## /{f=0} f && NF' "$readme" \
    | tr -s ' ' | tail -1 | cut -c1-700 | while IFS= read -r para; do say "$para"; echo; done
}

wiring_image() {
  [[ "$UPSTREAM_OK" == "1" ]] || return 0
  awk '/^## Wiring Diagram/{f=1;next} /^## /{f=0} f' "$(activity_path)/README.md" 2>/dev/null \
    | grep -oE 'https://[^)" ]+' | head -1 || true
}

# ------------------------------------------------------------------------------
# Default steps
# ------------------------------------------------------------------------------

default_step_overview() {
  heading "What you will build"
  say "$ACTIVITY_GOAL"
  heading "From the upstream project notes"
  readme_excerpt
  heading "Read the full activity page"
  cmd "$(opener) $(q "$(activity_url)")"
  pause
}

default_step_gather_parts() {
  heading "You need"
  bullet "PicoBricks base board (revision: ${BOARD}) with Raspberry Pi Pico / Pico W"
  bullet "Micro-USB data cable (not a charge-only cable)"
  local m
  for m in ${ACTIVITY_MODULES[@]+"${ACTIVITY_MODULES[@]}"}; do bullet "Module: $m"; done
  for m in ${ACTIVITY_EXTRAS[@]+"${ACTIVITY_EXTRAS[@]}"}; do bullet "Extra: $m"; done
  todo "Lay the parts out and check each one is present"
  pause
}

default_step_board_wiring() {
  heading "Board & wiring check"
  say "If your PicoBricks board is still in one piece, the on-board modules are already wired to the Pico. If you have split it, reconnect each module with the Grove cables as shown in the wiring diagram."
  local img; img="$(wiring_image)"
  if [[ -n "$img" ]]; then
    cmd "$(opener) $(q "$img")"
  else
    say "Wiring diagram: see the 'Wiring Diagram' section of the activity page."
  fi
  if (( ${#ACTIVITY_EXTRAS[@]} > 0 )); then
    todo "Connect the external parts listed in step 2 exactly as the diagram shows"
  fi
  todo "Unplug USB while you change any wiring"
  pause
}

default_step_open_code() {
  heading "Code for track: $(track_label "$TRACK")"
  local files f pref
  files="$(track_files "$TRACK")"
  pref="$(code_file)"
  if [[ -n "$files" ]]; then
    while IFS= read -r f; do
      if [[ "$f" == "$pref" ]]; then bullet "$(rel "$f")  ${_G}← use this for board ${BOARD}${_N}"
      else bullet "$(rel "$f")"; fi
    done <<< "$files"
  else
    bullet "$(rel "$pref")"
  fi
  case "$TRACK" in
    ide)
      say "The .pb file is the IDE's Blockly project (XML). Don't read it as text: you will open it in the PicoBricks IDE in step 7." ;;
    microblocks)
      say "The .ubp file is a MicroBlocks project. You can read it as text to get a feel for it, but the editor shows it as blocks."
      cmd "less $(qp "$pref")" ;;
    *)
      cmd "less $(qp "$pref")" ;;
  esac
  pause
}

default_step_read_code() {
  heading "Understand it before you run it"
  say "Work through these questions with the code open. Write the answers down; you'll use them in step 10."
  local c
  for c in ${ACTIVITY_CONCEPTS[@]+"${ACTIVITY_CONCEPTS[@]}"}; do todo "$c"; done
  local f; f="$(code_file)"
  case "$TRACK" in
    micropython)
      heading "Helpers"
      say "List every GPIO pin the program uses:"
      cmd "grep -nE 'Pin\\(|ADC\\(|PWM\\(' $(qp "$f")"
      say "List what comes from the picobricks library:"
      cmd "grep -n 'picobricks' $(qp "$f")" ;;
    arduino)
      heading "Helpers"
      say "Find the libraries this sketch needs (install them in step 7):"
      cmd "grep -n '#include' $(qp "$f")"
      cmd "grep -nE 'pinMode|analogRead|digitalRead' $(qp "$f")" ;;
    ide|microblocks)
      say "Read the blocks top to bottom: what happens once at start, and what repeats forever?" ;;
  esac
  pause
}

default_step_prepare_workspace() {
  heading "Make a working copy (never edit the upstream checkout)"
  say "Your copy lives in $(rel "$(track_work)")/. Everything under tmp/ is ignored by git."
  local src dst; src="$(code_file)"; dst="$(work_code_file)"
  cmd "mkdir -p $(qp "$(dirname "$dst")")"
  cmd "cp -n $(qp "$src") $(qp "$dst")"
  if [[ "$TRACK" == "micropython" ]]; then
    if uses_pb_lib; then
      say "This program imports the picobricks driver library. Copy it next to your code:"
      cmd "cp -n $(qp "$PICOBRICKS_DIR/$PB_LIB_FILE") $(qp "$(track_work)")/"
    fi
    local lib
    for lib in ${ACTIVITY_PY_LIBS[@]+"${ACTIVITY_PY_LIBS[@]}"}; do
      cmd "cp -n $(qp "$PICOBRICKS_DIR/$lib") $(qp "$(track_work)")/"
    done
  fi
  cmd "touch $(qp "$(notes_file)")"
  pause
}

default_step_load_code() {
  heading "Load the program onto the board: $(track_label "$TRACK")"
  local f; f="$(work_code_file)"
  case "$TRACK" in
    ide)
      say "Use Chrome or Edge, which support Web Serial. (Check the menu names against the PicoBricks IDE book, idebook.pdf.)"
      cmd "$(opener) $(q "$PB_IDE_URL")"
      todo "Plug the board in over USB and click Connect in the IDE; pick the Pico's serial port"
      todo "If the IDE offers to install MicroPython firmware, accept it and follow the prompts"
      todo "Open the project file: $(rel "$f")"
      todo "Look at the generated MicroPython code view and compare it with the blocks"
      ;;
    micropython)
      say "Needs MicroPython firmware on the Pico (see the 'Flash firmware' step in activities/00-setup.sh) and mpremote (or use Thonny instead)."
      cmd "mpremote connect auto fs ls"
      if uses_pb_lib; then
        cmd "mpremote connect auto fs cp $(qp "$(track_work)/picobricks.py") :picobricks.py"
      fi
      local lib
      for lib in ${ACTIVITY_PY_LIBS[@]+"${ACTIVITY_PY_LIBS[@]}"}; do
        cmd "mpremote connect auto fs cp $(qp "$(track_work)/$(basename "$lib")") :$(q "$(basename "$lib")")"
      done
      say "Run without saving (stops when you unplug or press Ctrl-C):"
      cmd "mpremote connect auto run $(qp "$f")"
      say "Optional: to make it start on every power-up, save it as main.py:"
      cmd "mpremote connect auto fs cp $(qp "$f") :main.py"
      ;;
    microblocks)
      say "Use Chrome or Edge, which support Web Serial."
      cmd "$(opener) $(q "$MICROBLOCKS_URL")"
      todo "Click Connect (USB icon) and select the Pico's serial port"
      todo "If asked, use 'update firmware on board' to install MicroBlocks on the Pico"
      todo "Drag $(rel "$f") onto the MicroBlocks window (or File → Open)"
      todo "Check the PicoBricks library is loaded (it appears in the block palette)"
      ;;
    arduino)
      local sketch fqbn="rp2040:rp2040:rpipico"
      sketch="$(dirname "$f")"
      say "Board package: Earle Philhower's arduino-pico (see 00-setup). For Pico W use FQBN rp2040:rp2040:rpipicow."
      cmd "grep -h '#include' $(qp "$f")"
      todo "Install any library from the #include list you don't have: arduino-cli lib search <name>"
      cmd "arduino-cli compile --fqbn $fqbn $(qp "$sketch")"
      todo "First upload: hold BOOTSEL while plugging in USB (the board mounts as RPI-RP2)"
      cmd "arduino-cli board list"
      cmd "arduino-cli upload --fqbn $fqbn -p <PORT> $(qp "$sketch")"
      ;;
  esac
  pause
}

default_step_run_observe() {
  heading "Run it and observe"
  say "Expected behaviour: $ACTIVITY_EXPECTED"
  case "$TRACK" in
    micropython) say "To see print() output, open the REPL (exit with Ctrl-]):"; cmd "mpremote connect auto repl" ;;
    arduino)     say "To see Serial output:"; cmd "arduino-cli monitor -p <PORT> -c baudrate=115200" ;;
    ide)         todo "Press Run in the IDE and watch the board" ;;
    microblocks) todo "Click the 'when started' script (or the green flag) and watch the board" ;;
  esac
  heading "If it doesn't work"
  bullet "Is the board connected and powered? Is the right serial port selected?"
  bullet "Is the code for the right board revision (${BOARD})?"
  bullet "If you split the board, check every Grove cable against the wiring diagram"
  bullet "Read the first error message carefully: it usually names a line or a missing module"
  pause
}

default_step_challenges() {
  heading "Make it yours"
  say "Edit your working copy only: $(rel "$(work_code_file)"). Re-run step 7 after each change."
  local c i=1
  for c in ${ACTIVITY_CHALLENGES[@]+"${ACTIVITY_CHALLENGES[@]}"}; do
    printf '      %d) %s\n' "$i" "$c"; i=$((i + 1))
  done
  pause
}

default_step_reflect() {
  heading "Reflect and record"
  say "Write a few lines in your notes: what worked, what surprised you, your answers from step 5, and what you changed in step 9."
  local nf; nf="$(notes_file)"
  cmd "printf '\\n## %s %s (%s, board %s)\\n\\n' $(q "$(date +%Y-%m-%d)") $(q "$ACTIVITY_TITLE") $TRACK $BOARD >> $(qp "$nf")"
  cmd "\${EDITOR:-vi} $(qp "$nf")"
  if [[ -n "${ACTIVITY_NEXT:-}" ]]; then
    heading "Next"
    say "Next walkthrough: activities/${ACTIVITY_NEXT}"
  fi
  pause
}

# step_* wrappers: activity scripts override these; an override can still call
# default_step_<name> to fall back to the stock behaviour.
for _n in overview gather_parts board_wiring open_code read_code prepare_workspace \
          load_code run_observe challenges reflect; do
  eval "step_${_n}() { default_step_${_n} \"\$@\"; }"
done
unset _n

use_default_steps() {
  add_step step_overview          "Overview: what you'll build"
  add_step step_gather_parts      "Gather the parts"
  add_step step_board_wiring      "Board & wiring check"
  add_step step_open_code         "Open the code"
  add_step step_read_code         "Read the code"
  add_step step_prepare_workspace "Prepare your workspace in ./tmp"
  add_step step_load_code         "Load the program onto the board"
  add_step step_run_observe       "Run and observe"
  add_step step_challenges        "Challenges"
  add_step step_reflect           "Reflect and record notes"
}
