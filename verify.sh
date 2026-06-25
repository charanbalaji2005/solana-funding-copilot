#!/usr/bin/env bash
# ==============================================================================
# verify.sh — Solana Funding Copilot Verification & Health Check Entrypoint
#
# Performs directory and file existence checks, validates bash syntax on scripts,
# finds broken relative Markdown links, and reports Claude Code skill installation status.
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
# Validation States
# ------------------------------------------------------------------------------
FILES_CHECK=true
FOLDERS_CHECK=true
LINKS_CHECK=true
SHELL_CHECK=true

BROKEN_LINKS_COUNT=0
SYNTAX_ERRORS_COUNT=0

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# ------------------------------------------------------------------------------
# 1. Essential Folder Structure Check
# ------------------------------------------------------------------------------
log_info "Verifying repository folder structure..."

REQUIRED_DIRS=(
  "skill"
  "agents"
  "commands"
  "frameworks"
  "rules"
)

for dir in "${REQUIRED_DIRS[@]}"; do
  if [ -d "$dir" ]; then
    log_verbose "Directory '$dir/' exists."
    if [ -z "$(ls -A "$dir")" ]; then
      log_warn "Directory '$dir/' is empty."
    fi
  else
    log_error "Missing Folder: '$dir/' does not exist."
    FOLDERS_CHECK=false
  fi
done

# ------------------------------------------------------------------------------
# 2. Essential Files Check
# ------------------------------------------------------------------------------
log_info "Verifying essential repository files..."

REQUIRED_FILES=(
  "README.md"
  "LICENSE"
  "install.sh"
  "skill/SKILL.md"
)

for file in "${REQUIRED_FILES[@]}"; do
  if [ -f "$file" ]; then
    log_verbose "File '$file' exists."
  else
    log_error "Missing File: '$file' does not exist."
    FILES_CHECK=false
  fi
done

# ------------------------------------------------------------------------------
# 3. Shell Scripts Syntax Check
# ------------------------------------------------------------------------------
log_info "Verifying shell script syntax (bash -n)..."

# Find shell scripts in root and scripts/ directory
SHELL_SCRIPTS=()
for f in *.sh; do
  if [ -f "$f" ]; then
    SHELL_SCRIPTS+=("$f")
  fi
done

if [ -d "scripts" ]; then
  for f in scripts/*.sh; do
    if [ -f "$f" ]; then
      SHELL_SCRIPTS+=("$f")
    fi
  done
fi

for script in "${SHELL_SCRIPTS[@]}"; do
  log_verbose "Compiling: $script"
  if bash -n "$script" 2>&1; then
    log_verbose "Syntax for '$script' is correct."
  else
    log_error "Syntax Error: '$script' contains compile errors."
    SYNTAX_ERRORS_COUNT=$((SYNTAX_ERRORS_COUNT + 1))
    SHELL_CHECK=false
  fi
done

# ------------------------------------------------------------------------------
# 4. Markdown Relative Link Validator
# ------------------------------------------------------------------------------
log_info "Validating Markdown links..."

MD_FILES=()
for f in *.md; do
  if [ -f "$f" ]; then
    MD_FILES+=("$f")
  fi
done

for dir in skill agents commands frameworks rules; do
  if [ -d "$dir" ]; then
    for f in "$dir"/*.md; do
      if [ -f "$f" ]; then
        MD_FILES+=("$f")
      fi
    done
  fi
done

for md_file in "${MD_FILES[@]}"; do
  log_verbose "Inspecting Markdown links in: $md_file"
  
  # Find markdown links like [text](path)
  LINKS=$(grep -o -E '\[[^]]*\]\([^)]+\)' "$md_file" || true)
  
  if [ -n "$LINKS" ]; then
    while IFS= read -r link; do
      [ -n "$link" ] || continue
      
      # Extract raw path inside the parenthesis
      raw_path=$(echo "$link" | sed -n 's/.*(\(.*\)).*/\1/p' || true)
      
      # Ignore remote URLs, anchors, mailto links
      case "$raw_path" in
        http://*|https://*|mailto:*|ftp://*)
          continue
          ;;
        \#*)
          # Internal section link, skip
          continue
          ;;
        "")
          continue
          ;;
      esac
      
      # Strip anchors from local link paths (e.g. file.md#section -> file.md)
      cleaned_path="${raw_path%%#*}"
      # URL decode %20
      cleaned_path=$(echo "$cleaned_path" | sed 's/%20/ /g')
      
      # Resolve path relative to the md file directory
      file_dir=$(dirname "$md_file")
      target_resolved="${file_dir}/${cleaned_path}"
      
      log_verbose "  Link target: $raw_path -> Resolved path: $target_resolved"
      
      if [ ! -e "$target_resolved" ]; then
        log_error "Broken Link in '$md_file': Target '$raw_path' (resolves to '$target_resolved') was not found."
        BROKEN_LINKS_COUNT=$((BROKEN_LINKS_COUNT + 1))
        LINKS_CHECK=false
      fi
    done <<< "$LINKS"
  fi
done

# ------------------------------------------------------------------------------
# 5. Skill Installation Status Verification
# ------------------------------------------------------------------------------
log_info "Verifying installation status..."

INSTALL_LOCAL=false
INSTALL_GLOBAL=false
LOCAL_PATH=".claude/skills/solana-funding-copilot"
GLOBAL_PATH="$HOME/.claude/skills/solana-funding-copilot"

if [ -f "$LOCAL_PATH/skill/SKILL.md" ]; then
  INSTALL_LOCAL=true
fi

if [ -f "$GLOBAL_PATH/skill/SKILL.md" ]; then
  INSTALL_GLOBAL=true
fi

# ------------------------------------------------------------------------------
# Final Status Reports
# ------------------------------------------------------------------------------
echo -e "\n${BOLD}====================================================${NC}"
echo -e "${BOLD}             Solana AI Kit Health Report            ${NC}"
echo -e "${BOLD}====================================================${NC}"

# Folder checks
if [ "$FOLDERS_CHECK" = true ]; then
  echo -e "  Required Folders:             ${GREEN}PASS${NC}"
else
  echo -e "  Required Folders:             ${RED}FAIL${NC} (Check logs for missing folders)"
fi

# File checks
if [ "$FILES_CHECK" = true ]; then
  echo -e "  Essential Files:              ${GREEN}PASS${NC}"
else
  echo -e "  Essential Files:              ${RED}FAIL${NC} (Check logs for missing files)"
fi

# Shell syntax checks
if [ "$SHELL_CHECK" = true ]; then
  echo -e "  Shell Script Syntax:          ${GREEN}PASS${NC}"
else
  echo -e "  Shell Script Syntax:          ${RED}FAIL${NC} ($SYNTAX_ERRORS_COUNT error(s) found)"
fi

# Link integrity
if [ "$LINKS_CHECK" = true ]; then
  echo -e "  Markdown Link Integrity:      ${GREEN}PASS${NC}"
else
  echo -e "  Markdown Link Integrity:      ${RED}FAIL${NC} ($BROKEN_LINKS_COUNT broken link(s) found)"
fi

# Installation status
if [ "$INSTALL_LOCAL" = true ] && [ "$INSTALL_GLOBAL" = true ]; then
  echo -e "  Skill Installation Status:    ${GREEN}INSTALLED${NC} (Both Local & Global)"
elif [ "$INSTALL_LOCAL" = true ]; then
  echo -e "  Skill Installation Status:    ${GREEN}INSTALLED${NC} (Local Only)"
elif [ "$INSTALL_GLOBAL" = true ]; then
  echo -e "  Skill Installation Status:    ${GREEN}INSTALLED${NC} (Global Only)"
else
  echo -e "  Skill Installation Status:    ${YELLOW}NOT INSTALLED${NC}"
fi

echo -e "${BOLD}====================================================${NC}\n"

# Verify all checks passed
if [ "$FILES_CHECK" = true ] && [ "$FOLDERS_CHECK" = true ] && [ "$SHELL_CHECK" = true ] && [ "$LINKS_CHECK" = true ]; then
  log_success "All validation checks passed successfully."
  exit 0
else
  log_error "Validation failed. Please correct the errors above."
  exit 1
fi
