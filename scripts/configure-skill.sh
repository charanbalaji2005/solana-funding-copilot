#!/usr/bin/env bash
# ==============================================================================
# configure-skill.sh — Solana Funding Copilot Skill Configurator
#
# Installs/syncs skill files (SKILL.md, agents, commands, frameworks, rules)
# to local or global Claude Code skill directories.
# Validates and sets up the environment configuration (.env) without overwriting.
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
GLOBAL_INSTALL=false
TARGET_DIR=""
VERBOSE=false

for arg in "$@"; do
  case "$arg" in
    -v|--verbose)
      VERBOSE=true
      ;;
    -g|--global)
      GLOBAL_INSTALL=true
      ;;
    -*)
      # Ignore other flags
      ;;
    *)
      if [ -z "$TARGET_DIR" ]; then
        TARGET_DIR="$arg"
      fi
      ;;
  esac
done

# Set default target directories if not provided
if [ -z "$TARGET_DIR" ]; then
  if [ "$GLOBAL_INSTALL" = true ]; then
    TARGET_DIR="$HOME/.claude/skills/solana-funding-copilot"
  else
    TARGET_DIR=".claude/skills/solana-funding-copilot"
  fi
fi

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
# Source Integrity Check
# ------------------------------------------------------------------------------
log_info "Verifying source files structure..."

if [ ! -f "skill/SKILL.md" ]; then
  log_error "Source file 'skill/SKILL.md' is missing. Cannot configure skill."
  exit 1
fi

REQUIRED_SOURCE_DIRS=(
  "agents"
  "commands"
  "frameworks"
  "rules"
)

for dir in "${REQUIRED_SOURCE_DIRS[@]}"; do
  if [ ! -d "$dir" ]; then
    log_error "Source directory '$dir/' is missing. Cannot configure skill."
    exit 1
  fi
done

log_success "Source structure verification passed."

# ------------------------------------------------------------------------------
# Environment Variables Configuration (.env)
# ------------------------------------------------------------------------------
log_info "Checking environment configuration..."
ENV_FILE=".env"

if [ ! -f "$ENV_FILE" ]; then
  log_info "No .env file found. Initializing a new .env file..."
  cat << 'EOF' > "$ENV_FILE"
# ==========================================
# Terminal AI Agent Framework Config
# ==========================================

# Active Provider (gemini, groq, openrouter, ollama)
ACTIVE_PROVIDER=groq

# Default Models
GROQ_MODEL=llama-3.3-70b-versatile
GEMINI_MODEL=gemini-1.5-flash
OPENROUTER_MODEL=meta-llama/llama-3.3-70b-instruct
OLLAMA_MODEL=llama3

# API Keys
GROQ_API_KEY=
GEMINI_API_KEY=
OPENROUTER_API_KEY=

# Ollama Endpoint
OLLAMA_HOST=http://localhost:11434

# Database and Logging
DATABASE_PATH=memory/memory.db
LOG_LEVEL=INFO
EOF
  log_success "Created .env file with default configuration template."
else
  log_verbose ".env file already exists. Inspecting configurations..."
  
  # Read ACTIVE_PROVIDER from env
  ACTIVE_PROV=$(grep -i "^ACTIVE_PROVIDER=" "$ENV_FILE" | cut -d'=' -f2 | sed -e 's/\r$//' -e 's/^["\x27]//' -e 's/["\x27]$//' || echo "")
  
  if [ -n "$ACTIVE_PROV" ]; then
    log_verbose "Active LLM provider configured: $ACTIVE_PROV"
    
    # Check matching API Key
    case "$ACTIVE_PROV" in
      groq)
        KEY_VAL=$(grep -i "^GROQ_API_KEY=" "$ENV_FILE" | cut -d'=' -f2 | sed -e 's/\r$//' -e 's/^["\x27]//' -e 's/["\x27]$//' || echo "")
        if [ -z "$KEY_VAL" ]; then
          log_warn "Active provider is 'groq' but GROQ_API_KEY is empty in .env. Please define it."
        else
          log_success "Active provider 'groq' is configured with an API key."
        fi
        ;;
      gemini)
        KEY_VAL=$(grep -i "^GEMINI_API_KEY=" "$ENV_FILE" | cut -d'=' -f2 | sed -e 's/\r$//' -e 's/^["\x27]//' -e 's/["\x27]$//' || echo "")
        if [ -z "$KEY_VAL" ]; then
          log_warn "Active provider is 'gemini' but GEMINI_API_KEY is empty in .env. Please define it."
        else
          log_success "Active provider 'gemini' is configured with an API key."
        fi
        ;;
      openrouter)
        KEY_VAL=$(grep -i "^OPENROUTER_API_KEY=" "$ENV_FILE" | cut -d'=' -f2 | sed -e 's/\r$//' -e 's/^["\x27]//' -e 's/["\x27]$//' || echo "")
        if [ -z "$KEY_VAL" ]; then
          log_warn "Active provider is 'openrouter' but OPENROUTER_API_KEY is empty in .env. Please define it."
        else
          log_success "Active provider 'openrouter' is configured with an API key."
        fi
        ;;
      ollama)
        HOST_VAL=$(grep -i "^OLLAMA_HOST=" "$ENV_FILE" | cut -d'=' -f2 | sed -e 's/\r$//' -e 's/^["\x27]//' -e 's/["\x27]$//' || echo "")
        log_info "Active provider is local Ollama. Host endpoint: $HOST_VAL"
        ;;
      *)
        log_warn "Unknown provider '$ACTIVE_PROV' is set as ACTIVE_PROVIDER in .env."
        ;;
    esac
  else
    log_warn "ACTIVE_PROVIDER key is missing or empty in .env."
  fi
fi

# ------------------------------------------------------------------------------
# Skill File Installation
# ------------------------------------------------------------------------------
log_info "Installing skill to: ${BOLD}${TARGET_DIR}${NC}"

# Create directories in target
if ! mkdir -p "$TARGET_DIR"/{skill,agents,commands,rules,frameworks}; then
  log_error "Failed to create target directories under '$TARGET_DIR'."
  exit 1
fi

# Copy files (idempotent overwrite)
log_verbose "Copying skill manifest..."
cp -r skill/* "$TARGET_DIR/skill/"

log_verbose "Copying agent instructions..."
cp -r agents/* "$TARGET_DIR/agents/"

log_verbose "Copying commands..."
cp -r commands/* "$TARGET_DIR/commands/"

log_verbose "Copying rules..."
cp -r rules/* "$TARGET_DIR/rules/"

log_verbose "Copying frameworks..."
cp -r frameworks/* "$TARGET_DIR/frameworks/"

if [ -f "README.md" ]; then
  log_verbose "Copying README.md..."
  cp README.md "$TARGET_DIR/"
fi

log_success "Claude Code skill files successfully configured and synced."
exit 0
