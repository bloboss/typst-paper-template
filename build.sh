#!/bin/bash
# Build script for Typst paper
# Compiles the paper and places output in bin/

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$SCRIPT_DIR/bin"
MAIN_FILE="$SCRIPT_DIR/main.typ"
OUTPUT_NAME="paper"

# Color output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo "======================================"
echo "Building Typst Paper"
echo "======================================"
echo ""

# Create bin directory if it doesn't exist
mkdir -p "$BIN_DIR"

# Check if typst is installed
if ! command -v typst &> /dev/null; then
  echo "Error: typst is not installed"
  echo "Please install from: https://github.com/typst/typst"
  exit 1
fi

# Check if main.typ exists
if [ ! -f "$MAIN_FILE" ]; then
  echo "Error: main.typ not found"
  exit 1
fi

echo -e "${YELLOW}Compiling main.typ...${NC}"

# Compile to PDF
typst compile "$MAIN_FILE" "$BIN_DIR/$OUTPUT_NAME.pdf"

if [ $? -eq 0 ]; then
  echo -e "${GREEN}✓ Successfully built: bin/$OUTPUT_NAME.pdf${NC}"

  # Show file size
  FILE_SIZE=$(du -h "$BIN_DIR/$OUTPUT_NAME.pdf" | cut -f1)
  echo "  File size: $FILE_SIZE"
else
  echo "Error: Build failed"
  exit 1
fi

echo ""
echo "======================================"
echo "Build Complete"
echo "======================================"
