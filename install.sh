#!/usr/bin/env bash
# ==============================================================================
# install.sh — Solana Funding Copilot Orchestrator Installer
#
# Runs:
#   1. install-deps.sh
#   2. setup-agents.sh
#   3. configure-skill.sh
#   4. validate.sh
#
# If any step fails, halts immediately with a clear error.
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

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "${BOLD}====================================================${NC}"
echo -e "${CYAN}${BOLD}       Installing Solana Funding Copilot...          ${NC}"
echo -e "${BOLD}====================================================${NC}\n"

# ------------------------------------------------------------------------------
# Orchestration Steps
# ------------------------------------------------------------------------------

# Step 1: Install Dependencies
echo -e "${BOLD}[Step 1 of 4] Verifying and Installing Dependencies...${NC}"
if ! bash "$SCRIPT_DIR/scripts/install-deps.sh" "${PASS_ARGS[@]}"; then
  log_error "Dependency verification step failed. Aborting installation."
  exit 1
fi
echo ""

# Step 2: Setup Agents
echo -e "${BOLD}[Step 2 of 4] Initializing Directories and AI Agents...${NC}"
if ! bash "$SCRIPT_DIR/scripts/setup-agents.sh" "${PASS_ARGS[@]}"; then
  log_error "Agent initialization step failed. Aborting installation."
  exit 1
fi
echo ""

# Step 3: Configure Skill
echo -e "${BOLD}[Step 3 of 4] Configuring Claude Code Skill...${NC}"
if ! bash "$SCRIPT_DIR/scripts/configure-skill.sh" "${PASS_ARGS[@]}"; then
  log_error "Skill configuration step failed. Aborting installation."
  exit 1
fi
echo ""

# Step 4: Validate Health Check
echo -e "${BOLD}[Step 4 of 4] Running Repository Health Validation...${NC}"
VALIDATE_ARGS=()
if [ "$VERBOSE" = true ]; then
  VALIDATE_ARGS+=("-v")
fi
if ! bash "$SCRIPT_DIR/scripts/validate.sh" "${VALIDATE_ARGS[@]}"; then
  log_error "Final repository validation failed. Aborting installation."
  exit 1
fi
echo ""

# ------------------------------------------------------------------------------
# Installation Summary and Next Steps
# ------------------------------------------------------------------------------
echo -e "${BOLD}====================================================${NC}"
echo -e "${GREEN}${BOLD}     Solana Funding Copilot Installed Successfully!  ${NC}"
echo -e "${BOLD}====================================================${NC}\n"

echo -e "Next steps to run the interactive CLI directly:"
echo -e "  1. Ensure you have activated your Python environment (if using one)."
echo -e "  2. Populate API keys in the generated ${BOLD}.env${NC} file."
echo -e "  3. Launch the agent framework:"
echo -e "     ${CYAN}python run.py${NC} (or run a single command: ${CYAN}python run.py /startup-assessment${NC})\n"

echo -e "To use this in Claude Code:"
echo -e "  • Verify your local skill directory matches your configuration."
echo -e "  • Available Commands in Claude Code:"
echo -e "     ${BOLD}/startup-assessment${NC}  <- Complete intake & stage detection"
echo -e "     ${BOLD}/find-grants${NC}          <- Grounded grant rankings & matches"
echo -e "     ${BOLD}/accelerator-match${NC}    <- Top accelerator options"
echo -e "     ${BOLD}/funding-roadmap${NC}      <- Actionable 90-day execution plan"
echo -e "     ${BOLD}/review-application${NC}    <- Review and grade grant/VC text"
echo -e ""
echo -e "Or ask naturally in Claude: ${ITALIC:-'Am I ready for a Solana grant?'}${NC}"
echo -e "${BOLD}====================================================${NC}"

exit 0

