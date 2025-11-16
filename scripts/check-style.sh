#!/bin/bash
# Master style checker for Typst paper
# Runs all style checking scripts on .typ files

set -e

SCRIPTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPTS_DIR")"

# Color output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo "======================================"
echo "Running Style Checks"
echo "======================================"
echo ""

# Find all .typ files
TYP_FILES=$(find "$PROJECT_ROOT" -name "*.typ" -type f \
  ! -path "*/bin/*" ! -path "*/.git/*")

if [ -z "$TYP_FILES" ]; then
  echo -e "${RED}No .typ files found!${NC}"
  exit 1
fi

TOTAL_ERRORS=0
TOTAL_FILES=0

for file in $TYP_FILES; do
  TOTAL_FILES=$((TOTAL_FILES + 1))
  RELATIVE_FILE="${file#$PROJECT_ROOT/}"

  echo -e "${YELLOW}Checking: $RELATIVE_FILE${NC}"
  echo "--------------------------------------"

  FILE_ERRORS=0

  # Check line length
  echo "→ Line length check..."
  if perl "$SCRIPTS_DIR/check-line-length.pl" "$file" 80; then
    echo -e "  ${GREEN}✓ Pass${NC}"
  else
    FILE_ERRORS=$((FILE_ERRORS + 1))
  fi
  echo ""

  # Check brackets
  echo "→ Bracket matching check..."
  if perl "$SCRIPTS_DIR/check-brackets.pl" "$file"; then
    echo -e "  ${GREEN}✓ Pass${NC}"
  else
    FILE_ERRORS=$((FILE_ERRORS + 1))
  fi
  echo ""

  # Check passive voice
  echo "→ Passive voice check..."
  if perl "$SCRIPTS_DIR/check-passive-voice.pl" "$file"; then
    echo -e "  ${GREEN}✓ Pass${NC}"
  else
    FILE_ERRORS=$((FILE_ERRORS + 1))
  fi
  echo ""

  # Check sentence length
  echo "→ Sentence length check..."
  if perl "$SCRIPTS_DIR/check-sentence-length.pl" "$file" 25; then
    echo -e "  ${GREEN}✓ Pass${NC}"
  else
    FILE_ERRORS=$((FILE_ERRORS + 1))
  fi
  echo ""

  # Check nominalizations (informational only)
  echo "→ Nominalization check (informational)..."
  perl "$SCRIPTS_DIR/check-nominalizations.pl" "$file" || true
  echo ""

  if [ $FILE_ERRORS -eq 0 ]; then
    echo -e "${GREEN}File passed all checks!${NC}"
  else
    echo -e "${RED}File had $FILE_ERRORS issue(s)${NC}"
    TOTAL_ERRORS=$((TOTAL_ERRORS + FILE_ERRORS))
  fi

  echo ""
  echo ""
done

echo "======================================"
echo "Style Check Summary"
echo "======================================"
echo "Files checked: $TOTAL_FILES"

if [ $TOTAL_ERRORS -eq 0 ]; then
  echo -e "${GREEN}All checks passed!${NC}"
  exit 0
else
  echo -e "${RED}Total issues found: $TOTAL_ERRORS${NC}"
  exit 1
fi
