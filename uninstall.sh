#!/usr/bin/env bash
# ==============================================================================
# uninstall.sh — Solana Funding Copilot Uninstaller
#
# Detects installations of the skill (locally and globally), prompts the user
# for confirmation before removal, deletes the files safely, cleans up
# database/logs if approved, and exits gracefully.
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
  NC='\033[0m' # No Color
else
  RED=''
  GREEN=''
  YELLOW=''
  BLUE=''
  NC=''
fi

# ------------------------------------------------------------------------------
# Argument Parsing
# ------------------------------------------------------------------------------
AUTO_CONFIRM=false
VERBOSE=false

for arg in "$@"; do
  case "$arg" in
    -y|--yes)
      AUTO_CONFIRM=true
      ;;
    -v|--verbose)
      VERBOSE=true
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

# ------------------------------------------------------------------------------
# Installation Detection
# ------------------------------------------------------------------------------
log_info "Detecting active installations of Solana Funding Copilot..."

LOCAL_PATH=".claude/skills/solana-funding-copilot"
GLOBAL_PATH="$HOME/.claude/skills/solana-funding-copilot"

LOCAL_FOUND=false
GLOBAL_FOUND=false

if [ -d "$LOCAL_PATH" ]; then
  LOCAL_FOUND=true
fi

if [ -d "$GLOBAL_PATH" ]; then
  GLOBAL_FOUND=true
fi

if [ "$LOCAL_FOUND" = false ] && [ "$GLOBAL_FOUND" = false ]; then
  log_success "No active installations of 'solana-funding-copilot' detected."
  log_info "Nothing to uninstall. Exiting successfully."
  exit 0
fi

# ------------------------------------------------------------------------------
# Uninstallation Handler
# ------------------------------------------------------------------------------
confirm_deletion() {
  local install_path="$1"
  if [ "$AUTO_CONFIRM" = true ]; then
    return 0
  fi

  echo -n -e "${YELLOW}[CONFIRM]${NC} Are you sure you want to remove the skill from '$install_path'? [y/N]: "
  read -r response
  case "$response" in
    [yY][eE][sS]|[yY])
      return 0
      ;;
    *)
      return 1
      ;;
  esac
}

removed_local=false
removed_global=false

# 1. Local Skill Removal
if [ "$LOCAL_FOUND" = true ]; then
  log_info "Found local installation at: $LOCAL_PATH"
  if confirm_deletion "$LOCAL_PATH"; then
    log_info "Removing local skill files..."
    rm -rf "$LOCAL_PATH"
    log_success "Local skill removed."
    removed_local=true
  else
    log_warn "Skipped local uninstallation."
  fi
fi

# 2. Global Skill Removal
if [ "$GLOBAL_FOUND" = true ]; then
  log_info "Found global installation at: $GLOBAL_PATH"
  if confirm_deletion "$GLOBAL_PATH"; then
    log_info "Removing global skill files..."
    rm -rf "$GLOBAL_PATH"
    log_success "Global skill removed."
    removed_global=true
  else
    log_warn "Skipped global uninstallation."
  fi
fi

# ------------------------------------------------------------------------------
# Optional Database / Log Cleanup
# ------------------------------------------------------------------------------
clean_local_data() {
  if [ "$AUTO_CONFIRM" = true ]; then
    return 0
  fi

  echo -n -e "${YELLOW}[CONFIRM]${NC} Do you want to delete local databases and logging history? (This deletes 'memory/' and 'logs/') [y/N]: "
  read -r response
  case "$response" in
    [yY][eE][sS]|[yY])
      return 0
      ;;
    *)
      return 1
      ;;
  esac
}

cleaned_data=false
if [ -d "memory" ] || [ -d "logs" ]; then
  if clean_local_data; then
    log_info "Cleaning local workspace temporary data..."
    rm -rf memory logs
    log_success "Cleaned up local memory/ and logs/ folders."
    cleaned_data=true
  else
    log_info "Retained local memory/ and logs/ directories."
  fi
fi

# ------------------------------------------------------------------------------
# Uninstallation Summary
# ------------------------------------------------------------------------------
echo -e "\n===================================================="
echo -e "              Uninstallation Summary                "
echo -e "===================================================="

if [ "$removed_local" = true ]; then
  echo -e "  Local Skill:          ${GREEN}UNINSTALLED${NC} (Deleted $LOCAL_PATH)"
else
  echo -e "  Local Skill:          ${YELLOW}RETAINED/ABSENT${NC}"
fi

if [ "$removed_global" = true ]; then
  echo -e "  Global Skill:         ${GREEN}UNINSTALLED${NC} (Deleted $GLOBAL_PATH)"
else
  echo -e "  Global Skill:         ${YELLOW}RETAINED/ABSENT${NC}"
fi

if [ "$cleaned_data" = true ]; then
  echo -e "  Workspace Temp Data:  ${GREEN}CLEANED${NC} (memory/ and logs/ deleted)"
else
  echo -e "  Workspace Temp Data:  ${YELLOW}UNTOUCHED${NC}"
fi

echo -e "====================================================\n"
log_success "Uninstallation process complete."
exit 0
