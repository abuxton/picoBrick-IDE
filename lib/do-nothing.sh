#!/usr/bin/env bash
# lib/do-nothing.sh — shared framework for PicoBricks do-nothing walkthroughs.
#
# Pattern: https://blog.danslimmon.com/2019/07/15/do-nothing-scripting-the-key-to-gradual-automation/
#
# Every walkthrough is a list of step functions. A step prints instructions and
# waits for the operator. To automate a step, redefine its function in the
# activity script — nothing else changes.
#
# Modes
#   guide    (default) print instructions + commands, wait for Enter. Runs nothing.
#   dry-run  (--dry-run | --noop | DRY_RUN=1) print everything, never wait, run nothing.
#   execute  (--execute) like guide, but commands emitted with `cmd` may be run
#            after a per-command y/N/q confirmation.
#
# Source this file; do not execute it. Compatible with bash 3.2 (stock macOS).
# shellcheck disable=SC2034  # many globals are consumed by sourcing scripts

if [[ -n "${_PB_DO_NOTHING_LOADED:-}" ]]; then return 0; fi
_PB_DO_NOTHING_LOADED=1

# ------------------------------------------------------------------------------
# Paths — everything temporary lives in ./tmp of this project, never /tmp
# ------------------------------------------------------------------------------
PB_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PB_TMP="${PB_ROOT}/tmp"
PICOBRICKS_DIR="${PICOBRICKS_DIR:-${PB_TMP}/PicoBricks}"
PICOBRICKS_REPO_URL="${PICOBRICKS_REPO_URL:-https://github.com/Robotistan/PicoBricks.git}"
PICOBRICKS_WEB_URL="https://github.com/Robotistan/PicoBricks/tree/main"
ACTIVITIES_SUBDIR="Software/Activities"

# ------------------------------------------------------------------------------
# Run-time options (set by parse_args)
# ------------------------------------------------------------------------------
MODE="guide"
if [[ "${DRY_RUN:-0}" == "1" || "${DRY_RUN:-}" == "true" ]]; then MODE="dry-run"; fi
TRACK="${PB_TRACK:-}"
BOARD="${PB_BOARD:-}"
FROM_STEP=1
ONLY_STEP=""
LIST_ONLY=0
NEEDS_TRACK=1          # setup walkthrough sets this to 0
NEEDS_UPSTREAM=1       # setup walkthrough sets this to 0
UPSTREAM_OK=0

STEP_FUNCS=()
STEP_TITLES=()
CURRENT_STEP=0

# ------------------------------------------------------------------------------
# Output helpers
# ------------------------------------------------------------------------------
if [[ -t 1 && -z "${NO_COLOR:-}" ]]; then
  _B=$'\033[1m'; _D=$'\033[2m'; _C=$'\033[36m'; _Y=$'\033[33m'; _G=$'\033[32m'; _R=$'\033[31m'; _N=$'\033[0m'
else
  _B=""; _D=""; _C=""; _Y=""; _G=""; _R=""; _N=""
fi

log_info()    { echo "ℹ $*"; }
log_success() { echo "${_G}✓${_N} $*"; }
log_warn()    { echo "${_Y}⚠${_N} $*" >&2; }
log_error()   { echo "${_R}✗${_N} $*" >&2; }
die()         { log_error "$*"; exit 1; }

# say: prose for the operator (wrapped, indented)
say() {
  local line
  printf '%s\n' "$*" | fold -s -w 76 | while IFS= read -r line; do
    printf '    %s\n' "$line"
  done
}

# heading: sub-heading inside a step
heading() { printf '\n    %s%s%s\n' "$_B" "$*" "$_N"; }

# bullet: list item
bullet() { printf '      • %s\n' "$*"; }

# todo: a manual action the operator performs (never automated)
todo() { printf '    %s☐%s %s\n' "$_Y" "$_N" "$*"; }

# q: shell-quote one argument for embedding in a cmd string
q() { printf '%q' "$1"; }

# qp: shell-quote a path, relative to the project root when possible
#     (cmd runs from the project root, so relative paths are safe and shorter)
qp() { printf '%q' "$(rel "$1")"; }

# rel: show a path relative to the project root when possible
rel() {
  case "$1" in
    "${PB_ROOT}"/*) printf '%s' "${1#"${PB_ROOT}"/}" ;;
    *)              printf '%s' "$1" ;;
  esac
}

# urlencode a path segment (spaces etc.) for GitHub links
urlencode() {
  local s="$1" out="" c i
  for (( i = 0; i < ${#s}; i++ )); do
    c="${s:i:1}"
    case "$c" in
      [a-zA-Z0-9.~_/-]) out+="$c" ;;
      *) out+=$(printf '%%%02X' "'$c") ;;
    esac
  done
  printf '%s' "$out"
}

# opener: platform command to open a URL / file
opener() {
  case "$(uname -s)" in
    Darwin) printf 'open' ;;
    *)      printf 'xdg-open' ;;
  esac
}

# ------------------------------------------------------------------------------
# Interaction
# ------------------------------------------------------------------------------

# _ask PROMPT VAR — read a line from the terminal (fails cleanly on EOF)
_ask() {
  local __prompt="$1" __var="$2" __reply=""
  if ! IFS= read -r -p "$__prompt" __reply; then
    echo
    die "No input available (EOF). For a non-interactive review use --dry-run."
  fi
  printf -v "$__var" '%s' "$__reply"
}

# pause: wait for the operator (no-op in dry-run). q quits with a resume hint.
pause() {
  [[ "$MODE" == "dry-run" ]] && { echo; return 0; }
  local reply
  _ask "    ${_D}↩  Enter = continue · q = quit${_N} " reply
  case "$reply" in
    q|Q) quit_with_resume ;;
  esac
  echo
}

quit_with_resume() {
  echo
  log_info "Stopped at step ${CURRENT_STEP}. Resume with:"
  echo "      $(rel "$0") --from ${CURRENT_STEP}${TRACK:+ --track $TRACK}${BOARD:+ --board $BOARD}"
  exit 0
}

# cmd "<shell command>" — a command the operator could run.
#   guide:   printed for the operator to run themselves
#   dry-run: printed with a [dry-run] marker
#   execute: printed, then offered for execution with y/N/q confirmation
# Only pass strings authored in these scripts; build paths with $(q "$path").
cmd() {
  local c="$1"
  case "$MODE" in
    dry-run) printf '    %s[dry-run]%s $ %s\n' "$_D" "$_N" "$c" ;;
    guide)   printf '    %s$ %s%s\n' "$_C" "$c" "$_N" ;;
    execute)
      printf '    %s$ %s%s\n' "$_C" "$c" "$_N"
      local reply
      _ask "      Run it now? [y/N/q] " reply
      case "$reply" in
        y|Y)
          local rc=0
          ( cd "$PB_ROOT" && eval "$c" ) || rc=$?
          if (( rc == 0 )); then log_success "done"; else log_warn "command exited with status $rc"; fi
          ;;
        q|Q) quit_with_resume ;;
        *)   printf '      %sskipped%s\n' "$_D" "$_N" ;;
      esac
      ;;
  esac
}

# ------------------------------------------------------------------------------
# Step registry
# ------------------------------------------------------------------------------

# add_step FUNC "Title"
add_step() { STEP_FUNCS+=("$1"); STEP_TITLES+=("$2"); }

list_steps() {
  local i
  for (( i = 0; i < ${#STEP_FUNCS[@]}; i++ )); do
    printf '  %2d. %s  %s(%s)%s\n' "$((i + 1))" "${STEP_TITLES[$i]}" "$_D" "${STEP_FUNCS[$i]}" "$_N"
  done
}

run_steps() {
  local total=${#STEP_FUNCS[@]} i n
  (( total > 0 )) || die "No steps registered."
  if [[ -n "$ONLY_STEP" ]]; then
    (( ONLY_STEP >= 1 && ONLY_STEP <= total )) || die "--only must be between 1 and $total"
  fi
  (( FROM_STEP >= 1 && FROM_STEP <= total )) || die "--from must be between 1 and $total"
  for (( i = 0; i < total; i++ )); do
    n=$((i + 1))
    (( n < FROM_STEP )) && continue
    [[ -n "$ONLY_STEP" && "$n" != "$ONLY_STEP" ]] && continue
    CURRENT_STEP=$n
    printf '\n%s==> Step %d/%d: %s%s\n' "$_B" "$n" "$total" "${STEP_TITLES[$i]}" "$_N"
    "${STEP_FUNCS[$i]}"
  done
}

# ------------------------------------------------------------------------------
# Arguments
# ------------------------------------------------------------------------------
usage() {
  cat <<EOF
Usage: $(rel "$0") [options]

Modes (default: guide — print each step and wait for Enter; runs nothing)
  -n, --dry-run, --noop   Print every step without pausing; run nothing
  -x, --execute           Offer to run automatable commands (asks y/N/q each time)

Progression
  -l, --list              List the steps and exit
  -f, --from N            Start at step N (resume)
  -o, --only N            Run only step N

Context
  -t, --track T           ide | micropython | microblocks | arduino
  -b, --board B           v1 | v2   (PicoBricks board revision)
  -h, --help              Show this help

Environment
  PICOBRICKS_DIR          Upstream checkout (default: ./tmp/PicoBricks)
  DRY_RUN=1               Same as --dry-run
  PB_TRACK / PB_BOARD     Defaults for --track / --board
  NO_COLOR=1              Disable colour
EOF
}

parse_args() {
  while (( $# > 0 )); do
    case "$1" in
      -n|--dry-run|--noop) MODE="dry-run" ;;
      -x|--execute)        MODE="execute" ;;
      -l|--list)           LIST_ONLY=1 ;;
      -f|--from)           [[ $# -ge 2 ]] || die "$1 needs a number"; FROM_STEP="$2"; shift ;;
      -o|--only)           [[ $# -ge 2 ]] || die "$1 needs a number"; ONLY_STEP="$2"; shift ;;
      -t|--track)          [[ $# -ge 2 ]] || die "$1 needs a value"; TRACK="$2"; shift ;;
      -b|--board)          [[ $# -ge 2 ]] || die "$1 needs a value"; BOARD="$2"; shift ;;
      -h|--help)           usage; exit 0 ;;
      *)                   usage >&2; die "Unknown option: $1" ;;
    esac
    shift
  done
  [[ "$FROM_STEP" =~ ^[0-9]+$ ]] || die "--from must be a number"
  [[ -z "$ONLY_STEP" || "$ONLY_STEP" =~ ^[0-9]+$ ]] || die "--only must be a number"
  case "$TRACK" in ""|ide|micropython|microblocks|arduino) ;; *) die "Unknown track: $TRACK" ;; esac
  BOARD="$(printf '%s' "$BOARD" | tr '[:upper:]' '[:lower:]')"
  case "$BOARD" in ""|v1|v2) ;; *) die "Unknown board: $BOARD (use v1 or v2)" ;; esac
}

# ------------------------------------------------------------------------------
# Upstream + track discovery
# ------------------------------------------------------------------------------

activity_path() { printf '%s/%s/%s' "$PICOBRICKS_DIR" "$ACTIVITIES_SUBDIR" "$ACTIVITY_DIR"; }
activity_url()  { printf '%s/%s/%s' "$PICOBRICKS_WEB_URL" "$ACTIVITIES_SUBDIR" "$(urlencode "$ACTIVITY_DIR")"; }

check_upstream() {
  if [[ -d "$PICOBRICKS_DIR/$ACTIVITIES_SUBDIR" ]]; then
    UPSTREAM_OK=1
    if [[ -n "${ACTIVITY_DIR:-}" && ! -d "$(activity_path)" ]]; then
      die "Activity folder not found: $(rel "$(activity_path)")"
    fi
    return 0
  fi
  UPSTREAM_OK=0
  local msg
  msg="Upstream PicoBricks repo not found at $(rel "$PICOBRICKS_DIR")."
  if [[ "$MODE" == "dry-run" ]]; then
    log_warn "$msg Continuing (dry-run) with placeholders."
    return 0
  fi
  log_error "$msg"
  echo "    Run the setup walkthrough first:  activities/00-setup.sh"
  echo "    or:  git clone $PICOBRICKS_REPO_URL $(rel "$PICOBRICKS_DIR")"
  echo "    or point PICOBRICKS_DIR at an existing checkout."
  exit 1
}

# track_ext TRACK — file extension for a track
track_ext() {
  case "$1" in
    ide) echo "pb" ;; micropython) echo "py" ;; microblocks) echo "ubp" ;; arduino) echo "ino" ;;
  esac
}

track_label() {
  case "$1" in
    ide) echo "PicoBricks IDE (blocks)" ;; micropython) echo "MicroPython" ;;
    microblocks) echo "MicroBlocks" ;;     arduino) echo "Arduino C++" ;;
  esac
}

# track_files TRACK — print matching code files (one per line, sorted)
track_files() {
  [[ "$UPSTREAM_OK" == "1" ]] || return 0
  find "$(activity_path)" -type f -name "*.$(track_ext "$1")" 2>/dev/null | LC_ALL=C sort
}

available_tracks() {
  local t out=""
  for t in ide micropython microblocks arduino; do
    [[ -n "$(track_files "$t")" ]] && out+="$t "
  done
  printf '%s' "${out% }"
}

# preferred_file — the code file that best matches TRACK + BOARD
#   files with v2/V2 in their name target PicoBricks V2 boards; v1 or unversioned
#   files are the V1 originals.
preferred_file() {
  local files f v2="" v1="" plain=""
  files="$(track_files "$TRACK")"
  [[ -n "$files" ]] || return 0
  while IFS= read -r f; do
    case "$(basename "$f")" in
      *[vV]2*) [[ -z "$v2" ]] && v2="$f" ;;
      *[vV]1*) [[ -z "$v1" ]] && v1="$f" ;;
      *)       [[ -z "$plain" ]] && plain="$f" ;;
    esac
  done <<< "$files"
  if [[ "$BOARD" == "v2" ]]; then
    printf '%s' "${v2:-${plain:-$v1}}"
  else
    printf '%s' "${v1:-${plain:-$v2}}"
  fi
}

choose_context() {
  [[ "$NEEDS_TRACK" == "1" ]] || return 0
  local avail; avail="$(available_tracks)"

  if [[ -z "$TRACK" ]]; then
    local def="ide"
    if [[ "$UPSTREAM_OK" == "1" && " $avail " != *" ide "* ]]; then def="${avail%% *}"; fi
    if [[ "$MODE" == "dry-run" || "$LIST_ONLY" == "1" ]]; then
      TRACK="$def"
    else
      echo "==> Choose a track"
      [[ -n "$avail" ]] && say "Available for this activity: $avail"
      _ask "    Track [$def]: " TRACK
      TRACK="${TRACK:-$def}"
      case "$TRACK" in ide|micropython|microblocks|arduino) ;; *) die "Unknown track: $TRACK" ;; esac
    fi
  fi

  if [[ "$UPSTREAM_OK" == "1" && " $avail " != *" $TRACK "* ]]; then
    die "No $(track_label "$TRACK") code for ${ACTIVITY_TITLE}. Available tracks: ${avail:-none}"
  fi

  if [[ -z "$BOARD" ]]; then
    if [[ "$MODE" == "dry-run" || "$LIST_ONLY" == "1" ]]; then
      BOARD="v2"
    else
      say "Board revision is printed on the PicoBricks base board. V2 boards use the SHTC3 temperature sensor and an I2C motor driver; V1 boards use DHT11."
      _ask "    Board [v2]: " BOARD
      BOARD="$(printf '%s' "${BOARD:-v2}" | tr '[:upper:]' '[:lower:]')"
      case "$BOARD" in v1|v2) ;; *) die "Unknown board: $BOARD" ;; esac
    fi
  fi
  echo
}

banner() {
  local title="$1" rule="══════════════════════════════════════════════════════════════"
  echo
  printf '%s%s%s\n' "$_B" "$rule" "$_N"
  printf '%s  %s%s\n' "$_B" "$title" "$_N"
  printf '%s%s%s\n' "$_B" "$rule" "$_N"
  printf '    mode: %s' "$MODE"
  [[ "$NEEDS_TRACK" == "1" ]] && printf ' · track: %s · board: %s' "${TRACK:-?}" "${BOARD:-?}"
  printf '\n'
  say "Run any command shown from the project root: $(rel "$PB_ROOT")"
  [[ "$MODE" == "dry-run" ]] && say "Dry-run: nothing will be executed and nothing will wait for input."
  [[ "$MODE" == "execute" ]] && say "Execute: you will be asked before any command runs."
  return 0
}

# do_nothing_main TITLE "$@" — standard entry point
do_nothing_main() {
  local title="$1"; shift
  parse_args "$@"
  cd "$PB_ROOT" || die "Cannot cd to $PB_ROOT"
  if [[ "$LIST_ONLY" == "1" ]]; then
    echo "$title — steps:"
    list_steps
    exit 0
  fi
  local total=${#STEP_FUNCS[@]}
  (( FROM_STEP >= 1 && FROM_STEP <= total )) || die "--from must be between 1 and $total"
  [[ -z "$ONLY_STEP" ]] || (( ONLY_STEP >= 1 && ONLY_STEP <= total )) || die "--only must be between 1 and $total"
  if [[ "$NEEDS_UPSTREAM" == "1" ]]; then check_upstream; fi
  choose_context
  banner "$title"
  run_steps
  echo
  log_success "Walkthrough complete: $title"
}
