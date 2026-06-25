#!/usr/bin/env bash
# ==============================================================================
# install-deps.sh — Solana Funding Copilot Dependency Validator & Installer
#
# Detects operating system, checks for core utilities, validates Python and pip,
# checks for Claude Code/Codex CLI, and installs python dependencies.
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
# Argument Parsing
# ------------------------------------------------------------------------------
VERBOSE=false
for arg in "$@"; do
  case "$arg" in
    -v|--verbose)
      VERBOSE=true
      shift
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

# ------------------------------------------------------------------------------
# OS Detection
# ------------------------------------------------------------------------------
log_info "Detecting Operating System..."
OS_UNAME="$(uname -s)"
OS_NAME="Unknown"

case "${OS_UNAME}" in
  Linux*)
    OS_NAME="Linux"
    ;;
  Darwin*)
    OS_NAME="macOS"
    ;;
  CYGWIN*|MINGW*|MSYS*)
    OS_NAME="Windows (POSIX Emulation)"
    ;;
  *)
    OS_NAME="Unknown (${OS_UNAME})"
    ;;
esac

log_success "Detected Platform: ${BOLD}${OS_NAME}${NC}"

# ------------------------------------------------------------------------------
# Dependency Tracking Variables
# ------------------------------------------------------------------------------
DEPS_OK=true
MISSING_CORE_TOOLS=()
MISSING_OPTIONAL_TOOLS=()

# ------------------------------------------------------------------------------
# Dependency Checks
# ------------------------------------------------------------------------------
check_core_tool() {
  local tool="$1"
  log_verbose "Verifying core tool: $tool"
  if command -v "$tool" >/dev/null 2>&1; then
    log_verbose "Core tool '$tool' is available at: $(command -v "$tool")"
    return 0
  else
    log_warn "Core tool '$tool' is missing."
    MISSING_CORE_TOOLS+=("$tool")
    DEPS_OK=false
    return 1
  fi
}

check_optional_tool() {
  local tool="$1"
  local install_cmd="$2"
  log_verbose "Verifying optional tool: $tool"
  if command -v "$tool" >/dev/null 2>&1; then
    log_verbose "Optional tool '$tool' is available at: $(command -v "$tool")"
    return 0
  else
    log_verbose "Optional tool '$tool' is missing."
    MISSING_OPTIONAL_TOOLS+=("$tool:$install_cmd")
    return 1
  fi
}

# 1. Check Core Shell Utilities
log_info "Verifying core shell utilities..."
for cmd in git bash curl grep sed awk; do
  check_core_tool "$cmd"
done

# 2. Check JQ (can be auto-installed or recommended)
if ! command -v jq >/dev/null 2>&1; then
  log_warn "JSON Processor 'jq' is missing."
  if [ "$OS_NAME" = "macOS" ]; then
    check_optional_tool "jq" "brew install jq"
  elif [ "$OS_NAME" = "Linux" ]; then
    check_optional_tool "jq" "sudo apt-get update && sudo apt-get install -y jq (or dnf/yum equivalent)"
  else
    check_optional_tool "jq" "Download from https://jqlang.github.io/jq/"
  fi
fi

# 3. Verify Python & Pip
log_info "Verifying Python 3 environment..."
PYTHON_BIN=""
if command -v python3 >/dev/null 2>&1; then
  PYTHON_BIN="python3"
elif command -v python >/dev/null 2>&1; then
  # Make sure it's Python 3
  if python -V 2>&1 | grep -q "Python 3"; then
    PYTHON_BIN="python"
  fi
fi

if [ -z "$PYTHON_BIN" ]; then
  log_error "Python 3 is NOT installed. Python >= 3.10 is required."
  DEPS_OK=false
else
  # Check version
  PY_VER=$("$PYTHON_BIN" -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')
  PY_MAJOR=$(echo "$PY_VER" | cut -d'.' -f1)
  PY_MINOR=$(echo "$PY_VER" | cut -d'.' -f2)
  log_success "Found Python version: ${PY_VER} (${PYTHON_BIN})"
  
  if [ "$PY_MAJOR" -lt 3 ] || { [ "$PY_MAJOR" -eq 3 ] && [ "$PY_MINOR" -lt 10 ]; }; then
    log_warn "Python version $PY_VER is below recommendation. Python >= 3.10 is recommended."
  fi

  # Check PIP
  log_info "Checking pip (Python package installer)..."
  PIP_BIN=""
  if command -v pip3 >/dev/null 2>&1; then
    PIP_BIN="pip3"
  elif command -v pip >/dev/null 2>&1; then
    PIP_BIN="pip"
  fi

  if [ -z "$PIP_BIN" ]; then
    log_warn "pip is missing. Package installation might fail."
    DEPS_OK=false
  else
    log_success "Found pip at: $(command -v "$PIP_BIN")"
  fi
fi

# 4. Check for Claude Code or Codex CLI
log_info "Checking AI Assistant CLI installations..."
CLAUDE_INSTALLED=false
CODEX_INSTALLED=false

if command -v claude >/dev/null 2>&1; then
  CLAUDE_INSTALLED=true
  log_success "Claude Code CLI detected: $(command -v claude)"
else
  log_warn "Claude Code CLI ('claude') not detected."
fi

if command -v codex >/dev/null 2>&1; then
  CODEX_INSTALLED=true
  log_success "Codex CLI detected: $(command -v codex)"
fi

if [ "$CLAUDE_INSTALLED" = false ] && [ "$CODEX_INSTALLED" = false ]; then
  log_info "To use this project as a Claude Code skill, you should install the CLI via:"
  log_info "  npm install -g @anthropic-ai/claude-code"
fi

# ------------------------------------------------------------------------------
# Try Installing Missing Optional Dependencies (like JQ)
# ------------------------------------------------------------------------------
if [ ${#MISSING_OPTIONAL_TOOLS[@]} -gt 0 ]; then
  log_info "Attempting to install missing optional tools..."
  for item in "${MISSING_OPTIONAL_TOOLS[@]}"; do
    tool_name="${item%%:*}"
    install_inst="${item#*:}"
    
    if [ "$tool_name" = "jq" ]; then
      log_info "Installing jq..."
      if [ "$OS_NAME" = "macOS" ] && command -v brew >/dev/null 2>&1; then
        brew install jq || log_warn "Failed to install jq via Homebrew."
      elif [ "$OS_NAME" = "Linux" ]; then
        if command -v apt-get >/dev/null 2>&1; then
          log_info "Running: sudo apt-get update && sudo apt-get install -y jq"
          sudo apt-get update && sudo apt-get install -y jq || log_warn "Failed to install jq via apt-get."
        elif command -v dnf >/dev/null 2>&1; then
          log_info "Running: sudo dnf install -y jq"
          sudo dnf install -y jq || log_warn "Failed to install jq via dnf."
        elif command -v yum >/dev/null 2>&1; then
          log_info "Running: sudo yum install -y jq"
          sudo yum install -y jq || log_warn "Failed to install jq via yum."
        else
          log_warn "No supported Linux package manager found. Please install jq manually."
        fi
      else
        log_warn "Cannot auto-install jq on $OS_NAME. Instruction: $install_inst"
      fi
    fi
  done
fi

# ------------------------------------------------------------------------------
# Python Requirements Installation
# ------------------------------------------------------------------------------
PYTHON_DEPS_MET=false
if [ -n "$PYTHON_BIN" ] && [ -n "$PIP_BIN" ]; then
  log_info "Checking python module dependencies..."
  MISSING_PY_MODULES=()
  # Standard packages in requirements.txt
  for mod in pydantic pydantic_settings httpx aiosqlite rich prompt_toolkit dotenv yaml; do
    if ! "$PYTHON_BIN" -c "import $mod" >/dev/null 2>&1; then
      MISSING_PY_MODULES+=("$mod")
    fi
  done

  if [ ${#MISSING_PY_MODULES[@]} -eq 0 ]; then
    log_success "All Python module requirements are satisfied."
    PYTHON_DEPS_MET=true
  else
    log_warn "Missing python module(s): ${MISSING_PY_MODULES[*]}"
    log_info "Attempting to install missing modules via: $PIP_BIN install -r requirements.txt"
    if [ -f "requirements.txt" ]; then
      if "$PIP_BIN" install -r requirements.txt; then
        log_success "Successfully installed python module dependencies."
        PYTHON_DEPS_MET=true
      else
        log_error "Failed to install dependencies from requirements.txt."
        DEPS_OK=false
      fi
    else
      log_error "requirements.txt not found. Cannot install Python modules."
      DEPS_OK=false
    fi
  fi
fi

# ------------------------------------------------------------------------------
# Summary Report
# ------------------------------------------------------------------------------
echo -e "\n${BOLD}====================================================${NC}"
echo -e "${BOLD}             Dependency Verification Summary        ${NC}"
echo -e "${BOLD}====================================================${NC}"

# Core tools check
if [ ${#MISSING_CORE_TOOLS[@]} -eq 0 ]; then
  echo -e "  Core Utilities:       ${GREEN}[OK]${NC} (git, bash, curl, grep, sed, awk)"
else
  echo -e "  Core Utilities:       ${RED}[MISSING]${NC} (${MISSING_CORE_TOOLS[*]})"
fi

# JQ check
if command -v jq >/dev/null 2>&1; then
  echo -e "  JSON Processor (jq):  ${GREEN}[OK]${NC}"
else
  echo -e "  JSON Processor (jq):  ${YELLOW}[MISSING]${NC} (optional)"
fi

# Python environment
if [ -n "$PYTHON_BIN" ]; then
  echo -e "  Python 3:             ${GREEN}[OK]${NC} ($PY_VER)"
else
  echo -e "  Python 3:             ${RED}[MISSING]${NC}"
fi

# Pip environment
if [ -n "$PIP_BIN" ]; then
  echo -e "  pip package manager:  ${GREEN}[OK]${NC}"
else
  echo -e "  pip package manager:  ${RED}[MISSING]${NC}"
fi

# Python requirements
if [ "$PYTHON_DEPS_MET" = true ]; then
  echo -e "  Python Libraries:     ${GREEN}[OK]${NC} (requirements.txt packages)"
else
  echo -e "  Python Libraries:     ${RED}[FAILED/MISSING]${NC}"
fi

# Claude Code CLI
if [ "$CLAUDE_INSTALLED" = true ]; then
  echo -e "  Claude Code CLI:      ${GREEN}[OK]${NC}"
else
  echo -e "  Claude Code CLI:      ${YELLOW}[NOT FOUND]${NC} (recommended for skills)"
fi

echo -e "${BOLD}====================================================${NC}\n"

if [ "$DEPS_OK" = true ]; then
  log_success "Dependency validation passed successfully."
  exit 0
else
  log_error "Dependency validation failed. Please address the errors above."
  exit 1
fi
