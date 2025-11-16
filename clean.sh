#!/bin/bash
# Clean script for Typst paper
# Removes build artifacts from bin/

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$SCRIPT_DIR/bin"

# Color output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo "======================================"
echo "Cleaning Build Artifacts"
echo "======================================"
echo ""

if [ -d "$BIN_DIR" ]; then
  echo -e "${YELLOW}Removing contents of bin/...${NC}"

  # Count files before deletion
  FILE_COUNT=$(find "$BIN_DIR" -type f | wc -l)

  if [ $FILE_COUNT -eq 0 ]; then
    echo "bin/ is already empty"
  else
    rm -rf "$BIN_DIR"/*
    echo -e "${GREEN}✓ Removed $FILE_COUNT file(s)${NC}"
  fi
else
  echo "bin/ directory does not exist"
fi

echo ""
echo "======================================"
echo "Clean Complete"
echo "======================================"
