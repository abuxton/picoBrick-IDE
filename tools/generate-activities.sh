#!/usr/bin/env bash
# tools/generate-activities.sh — write activities/NN-<slug>.sh from activities/catalog.tsv
#
# The generated scripts are meant to be edited by hand afterwards (that is how a
# step gets automated), so existing files are NEVER overwritten unless --force.
#
# Usage: tools/generate-activities.sh [--dry-run] [--force] [SLUG...]
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CATALOG="${ROOT}/activities/catalog.tsv"
OUT_DIR="${ROOT}/activities"
DRY_RUN="${DRY_RUN:-0}"
FORCE=0
ONLY=()

log_info()    { echo "ℹ $*"; }
log_success() { echo "✓ $*"; }
log_warn()    { echo "⚠ $*" >&2; }

while (( $# > 0 )); do
  case "$1" in
    -n|--dry-run|--noop) DRY_RUN=1 ;;
    --force)             FORCE=1 ;;
    -h|--help)           sed -n '2,8p' "$0"; exit 0 ;;
    -*)                  echo "Unknown option: $1" >&2; exit 1 ;;
    *)                   ONLY+=("$1") ;;
  esac
  shift
done

# emit_array NAME "a | b | c" — print a bash array assignment, one item per line
emit_array() {
  local name="$1" list="$2" item
  if [[ -z "$list" ]]; then printf '%s=()\n' "$name"; return; fi
  printf '%s=(\n' "$name"
  while IFS= read -r item; do
    item="$(printf '%s' "$item" | sed -e 's/^ *//' -e 's/ *$//')"
    [[ -n "$item" ]] && printf '  "%s"\n' "$item"
  done < <(printf '%s\n' "$list" | awk '{gsub(/ [|] /,"\n")}1')
  printf ')\n'
}

wanted() {
  local s="$1" o
  (( ${#ONLY[@]} == 0 )) && return 0
  for o in "${ONLY[@]}"; do [[ "$o" == "$s" ]] && return 0; done
  return 1
}

# Read catalog: skip comments + header; tabs → \037 so empty fields survive `read`
rows=()
while IFS= read -r line; do
  [[ -z "$line" || "$line" == \#* || "$line" == num$'\t'* ]] && continue
  rows+=("$(printf '%s' "$line" | tr '\t' '\037')")
done < "$CATALOG"

written=0; skipped=0
for (( i = 0; i < ${#rows[@]}; i++ )); do
  IFS=$'\037' read -r num slug dir title modules extras pylibs goal expected concepts challenges <<< "${rows[$i]}"
  wanted "$slug" || continue
  next=""
  if (( i + 1 < ${#rows[@]} )); then
    IFS=$'\037' read -r nnum nslug _ <<< "${rows[$((i + 1))]}"
    next="${nnum}-${nslug}.sh"
  fi
  file="${OUT_DIR}/${num}-${slug}.sh"

  if [[ -e "$file" && "$FORCE" != "1" ]]; then
    log_warn "exists, not overwriting: activities/$(basename "$file") (use --force)"
    skipped=$((skipped + 1)); continue
  fi
  if [[ "$DRY_RUN" == "1" ]]; then
    log_info "[DRY-RUN] Would write activities/$(basename "$file")"
    continue
  fi

  {
    cat <<EOF
#!/usr/bin/env bash
# ${num} · ${title} — do-nothing walkthrough
#
# Generated from activities/catalog.tsv by tools/generate-activities.sh, then
# yours to edit. To automate a step, redefine its function below the
# "Step overrides" marker (see README.md → "Automating a step").
#
# Usage: activities/${num}-${slug}.sh [--dry-run|--execute] [--track T] [--board v1|v2] [--list|--from N|--only N]
# shellcheck disable=SC2034  # metadata is read by lib/steps.sh
set -euo pipefail

HERE="\$(cd "\$(dirname "\${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/do-nothing.sh
source "\${HERE}/../lib/do-nothing.sh"
# shellcheck source=../lib/steps.sh
source "\${HERE}/../lib/steps.sh"

# ------------------------------------------------------------------------------
# Activity metadata
# ------------------------------------------------------------------------------
ACTIVITY_NUM="${num}"
ACTIVITY_SLUG="${slug}"
ACTIVITY_TITLE="${title}"
ACTIVITY_DIR="${dir}"   # under \${PICOBRICKS_DIR}/Software/Activities
ACTIVITY_NEXT="${next}"

ACTIVITY_GOAL="${goal}"
ACTIVITY_EXPECTED="${expected}"

EOF
    emit_array ACTIVITY_MODULES    "$modules"
    emit_array ACTIVITY_EXTRAS     "$extras"
    emit_array ACTIVITY_PY_LIBS    "$pylibs"
    emit_array ACTIVITY_CONCEPTS   "$concepts"
    emit_array ACTIVITY_CHALLENGES "$challenges"
    cat <<'EOF'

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
EOF
  } > "$file"
  chmod +x "$file"
  written=$((written + 1))
done

log_success "generated ${written}, skipped ${skipped}"
