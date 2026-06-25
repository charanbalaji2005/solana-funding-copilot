#!/usr/bin/env bash
# ==============================================================================
# update.sh — Solana Funding Copilot Auto-Updater
#
# Pulls the latest changes from the Git repository, refreshes/reinstalls
# the Claude Code skill files, and executes verification tests.
# ==============================================================================

set -euo pipefail

# ------------------------------------------------------------------------------
# Colors & Output Customization
# ------------------------------------------------------------------------------
if [ -t 1 ]; then
  RED='\033[0;31m'
  GREEN='\033[0;32m'
  YELLOW='\033[1;33m'
  BLUE='\033[0;34m'
  CYAN='\033[0;36m'
  BOLD='\033[1m'
  NC='\033[0m' # No Color
else
  RED=''
  GREEN=''
  YELLOW=''
  BLUE=''
  CYAN=''
  BOLD=''
  NC=''
fi

# ------------------------------------------------------------------------------
# Argument Parsing & Propagation
# ------------------------------------------------------------------------------
VERBOSE=false
PASS_ARGS=()

for arg in "$@"; do
  case "$arg" in
    -v|--verbose)
      VERBOSE=true
      PASS_ARGS+=("$arg")
      ;;
    *)
      PASS_ARGS+=("$arg")
      ;;
  esac
done

# ------------------------------------------------------------------------------
# Logging Functions
# ------------------------------------------------------------------------------
log_info() {
  echo -e "${BLUE}[INFO]${NC} $1"
}
log_success() {
  echo -e "${GREEN}[SUCCESS]${NC} $1"
}
log_warn() {
  echo -e "${YELLOW}[WARN]${NC} $1"
}
log_error() {
  echo -e "${RED}[ERROR]${NC} $1" >&2
}
log_verbose() {
  if [ "$VERBOSE" = true ]; then
    echo -e "${CYAN}[DEBUG]${NC} $1"
  fi
}

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

# Change directory to project root to run git and scripts
cd "$PROJECT_ROOT"

# ------------------------------------------------------------------------------
# 1. Git Pull Operations
# ------------------------------------------------------------------------------
log_info "Checking for repository updates..."

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  log_info "Git repository detected. Fetching latest changes..."
  
  # Check if there are local uncommitted changes
  if ! git diff-index --quiet HEAD --; then
    log_warn "You have local uncommitted changes. 'git pull' might trigger conflicts."
  fi
  
  if git pull; then
    log_success "Successfully pulled latest repository updates."
  fi
else
  log_warn "Not inside a Git repository. Skipping 'git pull'."
fi

# ------------------------------------------------------------------------------
# 2. Skill Refresh / Reinstallation
# ------------------------------------------------------------------------------
log_info "Refreshing Claude Code skill installation..."

if [ -f "scripts/configure-skill.sh" ]; then
  log_verbose "Executing configure-skill.sh with args: ${PASS_ARGS[*]}"
  if bash scripts/configure-skill.sh "${PASS_ARGS[@]}"; then
    log_success "Skill files refreshed successfully."
  else
    log_error "Failed to refresh skill files during configure-skill.sh."
    exit 1
  fi
else
  log_error "configure-skill.sh script not found at scripts/configure-skill.sh"
  exit 1
fi

# ------------------------------------------------------------------------------
# 3. Repository Validation Health Check
# ------------------------------------------------------------------------------
log_info "Running validation health check..."

if [ -f "scripts/validate.sh" ]; then
  # Only pass verbose flag to validate.sh if active
  VALIDATE_ARGS=()
  if [ "$VERBOSE" = true ]; then
    VALIDATE_ARGS+=("-v")
  fi
  
  log_verbose "Executing validate.sh with args: ${VALIDATE_ARGS[*]}"
  if bash scripts/validate.sh "${VALIDATE_ARGS[@]}"; then
    log_success "Verification tests completed successfully."
  else
    log_error "Validation check failed after update."
    exit 1
  fi
else
  log_error "validate.sh script not found at scripts/validate.sh"
  exit 1
fi

# ------------------------------------------------------------------------------
# Success Summary
# ------------------------------------------------------------------------------
echo -e "\n${BOLD}====================================================${NC}"
echo -e "${GREEN}${BOLD}           Update & Validation Succeeded!           ${NC}"
echo -e "${BOLD}====================================================${NC}"
echo -e "  • Git Pull:           ${GREEN}COMPLETE${NC}"
echo -e "  • Skill Refresh:      ${GREEN}SUCCESS${NC}"
echo -e "  • Health Validation:  ${GREEN}PASS${NC}"
echo -e "${BOLD}====================================================${NC}\n"

log_success "Solana Funding Copilot is fully up-to-date and verified."
exit 0
