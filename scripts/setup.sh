#!/bin/bash

################################################################################
# Quick Setup Script for File Upload Testing Project
# Description: Installs dependencies and prepares environment
################################################################################

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}╔═══════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     File Upload Testing Project - Quick Setup                ║${NC}"
echo -e "${BLUE}╚═══════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Get script directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"

echo -e "${BLUE}[*] Project root: $PROJECT_ROOT${NC}"
echo ""

# Check OS
echo -e "${BLUE}[*] Detecting operating system...${NC}"
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
    OS="linux"
    echo -e "${GREEN}[✓] Linux detected${NC}"
elif [[ "$OSTYPE" == "darwin"* ]]; then
    OS="mac"
    echo -e "${GREEN}[✓] macOS detected${NC}"
elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]]; then
    OS="windows"
    echo -e "${GREEN}[✓] Windows (Git Bash/Cygwin) detected${NC}"
else
    echo -e "${YELLOW}[!] Unknown OS: $OSTYPE${NC}"
    OS="unknown"
fi
echo ""

# Check Python
echo -e "${BLUE}[*] Checking Python installation...${NC}"
if command -v python3 &> /dev/null; then
    PYTHON_VERSION=$(python3 --version | cut -d' ' -f2)
    echo -e "${GREEN}[✓] Python 3 installed: $PYTHON_VERSION${NC}"
else
    echo -e "${RED}[!] Python 3 not found${NC}"
    echo -e "${YELLOW}[!] Please install Python 3.8 or higher${NC}"
    exit 1
fi
echo ""

# Check pip
echo -e "${BLUE}[*] Checking pip installation...${NC}"
if command -v pip3 &> /dev/null; then
    echo -e "${GREEN}[✓] pip3 found${NC}"
else
    echo -e "${RED}[!] pip3 not found${NC}"
    echo -e "${YELLOW}[!] Installing pip...${NC}"
    
    if [ "$OS" == "linux" ]; then
        sudo apt-get update
        sudo apt-get install -y python3-pip
    elif [ "$OS" == "mac" ]; then
        curl https://bootstrap.pypa.io/get-pip.py -o get-pip.py
        python3 get-pip.py
        rm get-pip.py
    fi
fi
echo ""

# Install Python dependencies
echo -e "${BLUE}[*] Installing Python dependencies...${NC}"
cd "$PROJECT_ROOT/tests" || exit 1

if [ -f "requirements.txt" ]; then
    pip3 install -r requirements.txt
    echo -e "${GREEN}[✓] Python dependencies installed${NC}"
else
    echo -e "${YELLOW}[!] requirements.txt not found${NC}"
    echo -e "${BLUE}[*] Installing essential packages...${NC}"
    pip3 install requests termcolor colorama
fi
echo ""

# Make scripts executable
echo -e "${BLUE}[*] Making scripts executable...${NC}"
chmod +x "$PROJECT_ROOT/scripts/"*.sh 2>/dev/null
chmod +x "$PROJECT_ROOT/payloads/reverse_shells/"*.sh 2>/dev/null
echo -e "${GREEN}[✓] Scripts are now executable${NC}"
echo ""

# Create results directory
echo -e "${BLUE}[*] Creating directories...${NC}"
mkdir -p "$PROJECT_ROOT/results"
mkdir -p "$PROJECT_ROOT/results/screenshots"
echo -e "${GREEN}[✓] Directories created${NC}"
echo ""

# Check optional tools
echo -e "${BLUE}[*] Checking optional tools...${NC}"

if command -v curl &> /dev/null; then
    echo -e "${GREEN}[✓] curl found${NC}"
else
    echo -e "${YELLOW}[!] curl not found (recommended for manual testing)${NC}"
fi

if command -v jq &> /dev/null; then
    echo -e "${GREEN}[✓] jq found${NC}"
else
    echo -e "${YELLOW}[!] jq not found (recommended for JSON parsing)${NC}"
fi

if command -v nc &> /dev/null; then
    echo -e "${GREEN}[✓] netcat found${NC}"
else
    echo -e "${YELLOW}[!] netcat not found (needed for reverse shells)${NC}"
fi
echo ""

# Test Python imports
echo -e "${BLUE}[*] Testing Python imports...${NC}"
python3 - <<EOF
import sys
try:
    import requests
    print("✓ requests module OK")
except ImportError as e:
    print(f"✗ requests module failed: {e}")
    sys.exit(1)

try:
    import termcolor
    print("✓ termcolor module OK")
except ImportError:
    print("⚠ termcolor module not available (optional)")
EOF

if [ $? -eq 0 ]; then
    echo -e "${GREEN}[✓] Python environment is ready${NC}"
else
    echo -e "${RED}[!] Python environment has issues${NC}"
fi
echo ""

# Summary
echo -e "${GREEN}╔═══════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║                    Setup Complete!                           ║${NC}"
echo -e "${GREEN}╚═══════════════════════════════════════════════════════════════╝${NC}"
echo ""

echo -e "${BLUE}Quick Start:${NC}"
echo ""
echo -e "1. Run automated tests:"
echo -e "   ${YELLOW}cd scripts${NC}"
echo -e "   ${YELLOW}./test_runner.sh -u http://target.com/upload.php -t auto${NC}"
echo ""
echo -e "2. Run interactive tests:"
echo -e "   ${YELLOW}cd tests${NC}"
echo -e "   ${YELLOW}python3 interactive_tester.py${NC}"
echo ""
echo -e "3. Generate polyglot files:"
echo -e "   ${YELLOW}cd payloads/polyglots${NC}"
echo -e "   ${YELLOW}python3 polyglot_generator.py${NC}"
echo ""
echo -e "4. Read documentation:"
echo -e "   ${YELLOW}cat docs/usage_guide.md${NC}"
echo ""

echo -e "${YELLOW}⚠ LEGAL WARNING:${NC}"
echo -e "This tool is for authorized security testing only."
echo -e "Unauthorized use is illegal. Always get written permission."
echo ""
