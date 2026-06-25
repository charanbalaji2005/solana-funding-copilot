#!/usr/bin/env bash
# ==============================================================================
# setup-agents.sh — Solana Funding Copilot Agent Manager
#
# Creates required directories, parses commands and skill manifests to extract
# references to agents, and validates that every referenced agent file exists.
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
# Directory Initialization
# ------------------------------------------------------------------------------
log_info "Initializing required workspace directories..."

REQUIRED_DIRS=(
  "agents"
  "commands"
  "frameworks"
  "rules"
  "skill"
  "memory"
  "logs"
)

for dir in "${REQUIRED_DIRS[@]}"; do
  if [ ! -d "$dir" ]; then
    log_info "Creating directory: $dir/"
    mkdir -p "$dir"
  else
    log_verbose "Directory already exists: $dir/"
  fi
done

# ------------------------------------------------------------------------------
# AI Agent Registration & Validation
# ------------------------------------------------------------------------------
log_info "Discovering and validating AI Agent definitions..."

# Collect agent references from commands
log_verbose "Scanning commands for agent references..."
COMMANDS_AGENT_REFS=""
if [ -d "commands" ] && [ "$(ls -A commands)" ]; then
  for file in commands/*.md; do
    [ -e "$file" ] || continue
    # Extract agent key from frontmatter
    ref=$(grep -i "^agent:" "$file" | head -n 1 | sed -e 's/agent:[[:space:]]*//i' -e 's/\r$//' -e 's/^["\x27]//' -e 's/["\x27]$//' || true)
    if [ -n "$ref" ]; then
      log_verbose "Command '$(basename "$file")' references agent: $ref"
      COMMANDS_AGENT_REFS="${COMMANDS_AGENT_REFS}${ref}\n"
    fi
  done
fi

# Collect agent references from SKILL.md
log_verbose "Scanning skill/SKILL.md for agent references..."
SKILL_AGENT_REFS=""
if [ -f "skill/SKILL.md" ]; then
  # Grab any mention of ../agents/xxxx.md or /agents/xxxx.md
  ref_links=$(grep -o '[^(/]*agents/[a-zA-Z0-9_-]\+\.md' skill/SKILL.md | sed -e 's/.*agents\///' -e 's/\.md$//' -e 's/\r$//' || true)
  if [ -n "$ref_links" ]; then
    log_verbose "SKILL.md references agents:\n$ref_links"
    SKILL_AGENT_REFS="${ref_links}\n"
  fi
fi

# Combine and de-duplicate referenced agents
ALL_REFERENCED_AGENTS=$(echo -e "${COMMANDS_AGENT_REFS}${SKILL_AGENT_REFS}" | grep -v '^$' | sort -u || true)

if [ -z "$ALL_REFERENCED_AGENTS" ]; then
  log_warn "No agent references found in commands/ or skill/SKILL.md."
fi

# Read existing agent files
EXISTING_AGENTS=""
if [ -d "agents" ] && [ "$(ls -A agents)" ]; then
  for file in agents/*.md; do
    [ -e "$file" ] || continue
    agent_name=$(basename "$file" .md)
    EXISTING_AGENTS="${EXISTING_AGENTS}${agent_name}\n"
  done
fi
EXISTING_AGENTS=$(echo -e "$EXISTING_AGENTS" | grep -v '^$' | sort -u || true)

# Validation check
AGENTS_VALID=true
FAILED_AGENTS=()
REGISTERED_AGENTS=()

# Process each referenced agent
while IFS= read -r agent_name; do
  [ -n "$agent_name" ] || continue
  
  agent_file="agents/${agent_name}.md"
  log_verbose "Validating referenced agent: $agent_name ($agent_file)"
  
  if [ -f "$agent_file" ]; then
    log_verbose "Agent file '$agent_file' exists."
    # Extract details from agent file frontmatter
    agent_desc=$(grep -i "^description:" "$agent_file" | head -n 1 | sed -e 's/description:[[:space:]]*//i' -e 's/\r$//' -e 's/^["\x27]//' -e 's/["\x27]$//' || echo "No description")
    REGISTERED_AGENTS+=("$agent_name:$agent_desc")
  else
    log_error "Missing Agent File: referenced agent '${agent_name}' was not found at '${agent_file}'"
    FAILED_AGENTS+=("$agent_name")
    AGENTS_VALID=false
  fi
done <<< "$ALL_REFERENCED_AGENTS"

# Process unused agents (exist in agents/ but not referenced)
UNUSED_AGENTS=()
while IFS= read -r existing_name; do
  [ -n "$existing_name" ] || continue
  if ! echo "$ALL_REFERENCED_AGENTS" | grep -q "^${existing_name}$"; then
    UNUSED_AGENTS+=("$existing_name")
  fi
done <<< "$EXISTING_AGENTS"

# ------------------------------------------------------------------------------
# Summary Report
# ------------------------------------------------------------------------------
echo -e "\n${BOLD}====================================================${NC}"
echo -e "${BOLD}             AI Agent Configuration Summary         ${NC}"
echo -e "${BOLD}====================================================${NC}"

if [ ${#REGISTERED_AGENTS[@]} -gt 0 ]; then
  echo -e "Registered & Validated Agents:"
  for agent_item in "${REGISTERED_AGENTS[@]}"; do
    name="${agent_item%%:*}"
    desc="${agent_item#*:}"
    # Truncate description for readability
    if [ ${#desc} -gt 60 ]; then
      desc="${desc:0:57}..."
    fi
    echo -e "  ${GREEN}✓${NC} ${BOLD}${name}${NC} — ${desc}"
  done
else
  echo -e "  ${YELLOW}No registered agents found.${NC}"
fi

if [ ${#FAILED_AGENTS[@]} -gt 0 ]; then
  echo -e "\n${RED}Broken Agent References:${NC}"
  for name in "${FAILED_AGENTS[@]}"; do
    echo -e "  ${RED}✗${NC} ${name} (Missing agents/${name}.md)"
  done
fi

if [ ${#UNUSED_AGENTS[@]} -gt 0 ]; then
  echo -e "\nUnreferenced Agents (present in agents/ but not used in routing):"
  for name in "${UNUSED_AGENTS[@]}"; do
    echo -e "  ${YELLOW}?${NC} ${name}"
  done
fi

echo -e "${BOLD}====================================================${NC}\n"

if [ "$AGENTS_VALID" = true ]; then
  log_success "AI Agent initialization and verification complete."
  exit 0
else
  log_error "AI Agent verification failed. Please fix missing agent files."
  exit 1
fi
