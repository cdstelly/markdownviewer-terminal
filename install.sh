#!/bin/bash
# Markdown Terminal Viewer - Installation Script
# Version 2.2.0

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

echo -e "${CYAN}╔════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║  Markdown Terminal Viewer v2.2.0      ║${NC}"
echo -e "${CYAN}║  Installation Script                  ║${NC}"
echo -e "${CYAN}╚════════════════════════════════════════╝${NC}"
echo

# Check for Python 3
if ! command -v python3 &> /dev/null; then
    echo -e "${RED}Error: Python 3 is required but not installed.${NC}"
    echo "Please install Python 3 and try again."
    exit 1
fi

echo -e "${GREEN}✓${NC} Python 3 found: $(python3 --version)"

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
MD_SCRIPT="$SCRIPT_DIR/md"

# Check if md script exists
if [ ! -f "$MD_SCRIPT" ]; then
    echo -e "${RED}Error: md script not found at $MD_SCRIPT${NC}"
    exit 1
fi

echo -e "${GREEN}✓${NC} Found md script at: $MD_SCRIPT"
echo

# Determine installation method
echo "Choose installation method:"
echo "  1) Copy to /usr/local/bin (recommended, requires sudo)"
echo "  2) Create symlink in /usr/local/bin (requires sudo)"
echo "  3) Copy to ~/.local/bin (no sudo required)"
echo "  4) Show manual installation instructions"
echo

read -p "Enter choice [1-4]: " choice

case $choice in
    1)
        echo -e "${BLUE}Installing to /usr/local/bin...${NC}"
        sudo cp "$MD_SCRIPT" /usr/local/bin/md
        sudo chmod +x /usr/local/bin/md
        echo -e "${GREEN}✓ Installed successfully!${NC}"
        ;;
    2)
        echo -e "${BLUE}Creating symlink in /usr/local/bin...${NC}"
        sudo ln -sf "$MD_SCRIPT" /usr/local/bin/md
        echo -e "${GREEN}✓ Symlink created successfully!${NC}"
        ;;
    3)
        mkdir -p ~/.local/bin
        cp "$MD_SCRIPT" ~/.local/bin/md
        chmod +x ~/.local/bin/md
        echo -e "${GREEN}✓ Installed to ~/.local/bin/md${NC}"
        echo
        echo -e "${YELLOW}Note: Make sure ~/.local/bin is in your PATH.${NC}"
        echo "Add this to your ~/.bashrc or ~/.zshrc:"
        echo -e "${CYAN}export PATH=\"\$HOME/.local/bin:\$PATH\"${NC}"
        ;;
    4)
        echo -e "${BLUE}Manual Installation Instructions:${NC}"
        echo
        echo "Option 1: Copy to system directory (requires sudo)"
        echo -e "  ${CYAN}sudo cp $MD_SCRIPT /usr/local/bin/md${NC}"
        echo -e "  ${CYAN}sudo chmod +x /usr/local/bin/md${NC}"
        echo
        echo "Option 2: Create symlink (requires sudo)"
        echo -e "  ${CYAN}sudo ln -s $MD_SCRIPT /usr/local/bin/md${NC}"
        echo
        echo "Option 3: Install to user directory"
        echo -e "  ${CYAN}mkdir -p ~/.local/bin${NC}"
        echo -e "  ${CYAN}cp $MD_SCRIPT ~/.local/bin/md${NC}"
        echo -e "  ${CYAN}chmod +x ~/.local/bin/md${NC}"
        echo -e "  ${CYAN}export PATH=\"\$HOME/.local/bin:\$PATH\"${NC}"
        exit 0
        ;;
    *)
        echo -e "${RED}Invalid choice${NC}"
        exit 1
        ;;
esac

echo
echo -e "${GREEN}╔════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║  Installation Complete!                ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════╝${NC}"
echo
echo "Try it out:"
echo -e "  ${CYAN}md --version${NC}"
echo -e "  ${CYAN}md --help${NC}"
echo -e "  ${CYAN}md README.md${NC}"
echo -e "  ${CYAN}md SHOWCASE.md${NC}"
echo
echo "For more information:"
echo -e "  ${CYAN}md FEATURES.md${NC}"
echo -e "  ${CYAN}md CHANGELOG.md${NC}"
echo
echo -e "Happy reading! 📖 ✨"
