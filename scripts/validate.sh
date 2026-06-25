#!/usr/bin/env bash
# ==============================================================================
# validate.sh — Solana Funding Copilot Repository Health Check & Validator
#
# Performs checks on essential repository files, folder structure, syntax
# checks for shell scripts, and detects broken relative links in markdown.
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

# ------------------------------------------------------------------------------
# 1. Essential Files Verification
# ------------------------------------------------------------------------------
log_info "Verifying essential repository files..."

ESSENTIAL_FILES=(
  "README.md"
  "LICENSE"
  "install.sh"
  "skill/SKILL.md"
)

for file in "${ESSENTIAL_FILES[@]}"; do
  if [ -f "$file" ]; then
    log_verbose "File '$file' exists."
  else
    log_error "Missing Essential File: '$file' is required but does not exist."
    FILES_CHECK=false
  fi
done

# ------------------------------------------------------------------------------
# 2. Directory Structure Verification
# ------------------------------------------------------------------------------
log_info "Verifying required directories..."

REQUIRED_DIRS=(
  "agents"
  "commands"
  "frameworks"
  "rules"
)

for dir in "${REQUIRED_DIRS[@]}"; do
  if [ -d "$dir" ]; then
    log_verbose "Directory '$dir/' exists."
    # Ensure it's not empty
    if [ -z "$(ls -A "$dir")" ]; then
      log_warn "Directory '$dir/' is empty."
    fi
  else
    log_error "Missing Directory: '$dir/' is required but does not exist."
    FOLDERS_CHECK=false
  fi
done

# ------------------------------------------------------------------------------
# 3. Shell Scripts Syntax Check
# ------------------------------------------------------------------------------
log_info "Running shell script syntax checks (bash -n)..."

# Find shell scripts in root and scripts/ directory
SHELL_SCRIPTS=()
if [ -f "install.sh" ]; then
  SHELL_SCRIPTS+=("install.sh")
fi

if [ -d "scripts" ]; then
  for f in scripts/*.sh; do
    if [ -f "$f" ]; then
      SHELL_SCRIPTS+=("$f")
    fi
  done
fi

for script in "${SHELL_SCRIPTS[@]}"; do
  log_verbose "Syntax checking: $script"
  if bash -n "$script" 2>&1; then
    log_verbose "Syntax for '$script' is correct."
  else
    log_error "Syntax Error in script: '$script' failed compilation checks."
    SYNTAX_ERRORS_COUNT=$((SYNTAX_ERRORS_COUNT + 1))
    SHELL_CHECK=false
  fi
done

# ------------------------------------------------------------------------------
# 4. Markdown Relative Link Validator
# ------------------------------------------------------------------------------
log_info "Validating relative links in Markdown files..."

# Find all markdown files in relevant directories
MD_FILES=()
# Root md files
for f in *.md; do
  if [ -f "$f" ]; then
    MD_FILES+=("$f")
  fi
done

# Subdirectories md files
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
  log_verbose "Checking links in: $md_file"
  
  # Read links in format [text](path)
  # grep -o outputs each match on a separate line
  LINKS=$(grep -o -E '\[[^]]*\]\([^)]+\)' "$md_file" || true)
  
  if [ -n "$LINKS" ]; then
    while IFS= read -r link; do
      [ -n "$link" ] || continue
      
      # Extract path between ()
      raw_path=$(echo "$link" | sed -n 's/.*(\(.*\)).*/\1/p' || true)
      
      # Skip web URLs, anchors, mailto links
      case "$raw_path" in
        http://*|https://*|mailto:*|ftp://*)
          log_verbose "  Ignoring remote link: $raw_path"
          continue
          ;;
        \#*)
          # Internal section anchor link, skip
          continue
          ;;
        "")
          continue
          ;;
      esac
      
      # Strip anchors from local link paths (e.g., file.md#section-name -> file.md)
      cleaned_path="${raw_path%%#*}"
      # URL decode %20 to space
      cleaned_path=$(echo "$cleaned_path" | sed 's/%20/ /g')
      
      # Find target file relative to the source markdown directory
      file_dir=$(dirname "$md_file")
      target_resolved="${file_dir}/${cleaned_path}"
      
      log_verbose "  Checking path: $raw_path -> Resolved: $target_resolved"
      
      if [ ! -e "$target_resolved" ]; then
        log_error "Broken Link in '$md_file': '$raw_path' (resolves to '$target_resolved') does not exist."
        BROKEN_LINKS_COUNT=$((BROKEN_LINKS_COUNT + 1))
        LINKS_CHECK=false
      fi
    done <<< "$LINKS"
  fi
done

# ------------------------------------------------------------------------------
# Final Status Reports & Exit Code
# ------------------------------------------------------------------------------
echo -e "\n${BOLD}====================================================${NC}"
echo -e "${BOLD}             Solana AI Kit Health Report            ${NC}"
echo -e "${BOLD}====================================================${NC}"

# Section 1: Essential Files
if [ "$FILES_CHECK" = true ]; then
  echo -e "  Essential Files Checklist:    ${GREEN}PASS${NC}"
else
  echo -e "  Essential Files Checklist:    ${RED}FAIL${NC} (Check logs for missing files)"
fi

# Section 2: Directory Structure
if [ "$FOLDERS_CHECK" = true ]; then
  echo -e "  Directory Structure:          ${GREEN}PASS${NC}"
else
  echo -e "  Directory Structure:          ${RED}FAIL${NC} (Check logs for missing directories)"
fi

# Section 3: Shell Script Syntax
if [ "$SHELL_CHECK" = true ]; then
  echo -e "  Shell Script Syntax:          ${GREEN}PASS${NC} (Syntax is valid)"
else
  echo -e "  Shell Script Syntax:          ${RED}FAIL${NC} ($SYNTAX_ERRORS_COUNT error(s) found)"
fi

# Section 4: Markdown Link Integrity
if [ "$LINKS_CHECK" = true ]; then
  echo -e "  Markdown Link Integrity:      ${GREEN}PASS${NC} (No broken relative links)"
else
  echo -e "  Markdown Link Integrity:      ${RED}FAIL${NC} ($BROKEN_LINKS_COUNT broken link(s) found)"
fi

echo -e "${BOLD}====================================================${NC}\n"

# Verify all checks passed
if [ "$FILES_CHECK" = true ] && [ "$FOLDERS_CHECK" = true ] && [ "$SHELL_CHECK" = true ] && [ "$LINKS_CHECK" = true ]; then
  log_success "Repository health validation successful. Ready for Solana AI Kit submission!"
  exit 0
else
  log_error "Repository validation failed. Please fix the items listed above."
  exit 1
fi
