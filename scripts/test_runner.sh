#!/bin/bash

################################################################################
# File Upload Vulnerability Testing - Main Test Runner
# Description: Automated testing suite for file upload vulnerabilities
# Author: Security Testing Team
# Version: 1.0
################################################################################

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Banner
print_banner() {
    echo -e "${CYAN}"
    echo "╔═══════════════════════════════════════════════════════════════╗"
    echo "║                                                               ║"
    echo "║       File Upload Vulnerability Testing Suite v1.0           ║"
    echo "║       Automated Security Assessment Tool                     ║"
    echo "║                                                               ║"
    echo "╚═══════════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

# Help menu
show_help() {
    cat << EOF
Usage: ./test_runner.sh [OPTIONS]

OPTIONS:
    -u, --url URL           Target upload URL (required)
    -p, --payload FILE      Payload file to use (default: simple_shell.php)
    -t, --type TYPE         Test type: all, auto, manual, polyglot
    -o, --output DIR        Output directory for results
    -h, --help              Show this help message

EXAMPLES:
    # Run all automated tests
    ./test_runner.sh -u http://target.com/upload.php -t auto

    # Test with specific payload
    ./test_runner.sh -u http://target.com/upload.php -p advanced_shell.php

    # Test polyglot files
    ./test_runner.sh -u http://target.com/upload.php -t polyglot

    # Interactive manual testing
    ./test_runner.sh -u http://target.com/upload.php -t manual

EOF
}

# Check dependencies
check_dependencies() {
    echo -e "${BLUE}[*] Checking dependencies...${NC}"
    
    local missing_deps=0
    
    # Check for Python 3
    if ! command -v python3 &> /dev/null; then
        echo -e "${RED}[!] Python 3 is not installed${NC}"
        missing_deps=1
    else
        echo -e "${GREEN}[✓] Python 3 found${NC}"
    fi
    
    # Check for pip
    if ! command -v pip3 &> /dev/null; then
        echo -e "${RED}[!] pip3 is not installed${NC}"
        missing_deps=1
    else
        echo -e "${GREEN}[✓] pip3 found${NC}"
    fi
    
    # Check for curl
    if ! command -v curl &> /dev/null; then
        echo -e "${YELLOW}[!] curl is not installed (optional but recommended)${NC}"
    else
        echo -e "${GREEN}[✓] curl found${NC}"
    fi
    
    # Check Python packages
    echo -e "${BLUE}[*] Checking Python packages...${NC}"
    if python3 -c "import requests" 2>/dev/null; then
        echo -e "${GREEN}[✓] requests module found${NC}"
    else
        echo -e "${YELLOW}[!] requests module not found - installing...${NC}"
        pip3 install requests
    fi
    
    if [ $missing_deps -eq 1 ]; then
        echo -e "${RED}[!] Please install missing dependencies${NC}"
        exit 1
    fi
    
    echo ""
}

# Setup environment
setup_environment() {
    echo -e "${BLUE}[*] Setting up environment...${NC}"
    
    # Get script directory
    SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
    PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
    
    # Define directories
    PAYLOADS_DIR="$PROJECT_ROOT/payloads"
    TESTS_DIR="$PROJECT_ROOT/tests"
    RESULTS_DIR="$PROJECT_ROOT/results"
    
    # Create results directory if it doesn't exist
    mkdir -p "$RESULTS_DIR"
    mkdir -p "$RESULTS_DIR/screenshots"
    
    echo -e "${GREEN}[✓] Environment ready${NC}"
    echo ""
}

# Run automated tests
run_automated_tests() {
    local url=$1
    local payload=$2
    local output=$3
    
    echo -e "${CYAN}╔═══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║           Running Automated Upload Tests                     ║${NC}"
    echo -e "${CYAN}╚═══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    
    echo -e "${BLUE}[*] Target URL: ${url}${NC}"
    echo -e "${BLUE}[*] Payload: ${payload}${NC}"
    echo -e "${BLUE}[*] Output: ${output}${NC}"
    echo ""
    
    # Run Python testing script
    cd "$TESTS_DIR" || exit 1
    
    if [ -f "upload_tests.py" ]; then
        python3 upload_tests.py -u "$url" -f "$payload" -o "$output"
    else
        echo -e "${RED}[!] upload_tests.py not found${NC}"
        exit 1
    fi
    
    echo ""
    echo -e "${GREEN}[✓] Automated tests completed${NC}"
}

# Run polyglot tests
run_polyglot_tests() {
    local url=$1
    local output=$2
    
    echo -e "${CYAN}╔═══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║              Testing Polyglot Files                          ║${NC}"
    echo -e "${CYAN}╚═══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    
    local polyglot_dir="$PAYLOADS_DIR/polyglots"
    
    if [ ! -d "$polyglot_dir" ]; then
        echo -e "${RED}[!] Polyglot directory not found${NC}"
        exit 1
    fi
    
    echo -e "${BLUE}[*] Generating fresh polyglot files...${NC}"
    cd "$polyglot_dir" || exit 1
    
    if [ -f "polyglot_generator.py" ]; then
        python3 polyglot_generator.py
        echo ""
    fi
    
    echo -e "${BLUE}[*] Testing polyglot uploads...${NC}"
    cd "$TESTS_DIR" || exit 1
    
    for polyglot in "$polyglot_dir"/*.php; do
        if [ -f "$polyglot" ]; then
            echo -e "${YELLOW}[→] Testing: $(basename "$polyglot")${NC}"
            python3 upload_tests.py -u "$url" -f "$polyglot" -o "$output"
        fi
    done
    
    echo ""
    echo -e "${GREEN}[✓] Polyglot tests completed${NC}"
}

# Run manual interactive tests
run_manual_tests() {
    local url=$1
    
    echo -e "${CYAN}╔═══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║           Interactive Manual Testing Mode                    ║${NC}"
    echo -e "${CYAN}╚═══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    
    cd "$TESTS_DIR" || exit 1
    
    if [ -f "interactive_tester.py" ]; then
        python3 interactive_tester.py
    else
        echo -e "${RED}[!] interactive_tester.py not found${NC}"
        exit 1
    fi
}

# Generate report summary
generate_summary() {
    local output=$1
    
    echo ""
    echo -e "${CYAN}╔═══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║                    Test Summary                              ║${NC}"
    echo -e "${CYAN}╚═══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
    
    # Find most recent results file
    local latest_result=$(ls -t "$output"/test_results_*.json 2>/dev/null | head -1)
    
    if [ -f "$latest_result" ]; then
        echo -e "${GREEN}[✓] Results saved: $latest_result${NC}"
        echo ""
        
        # Parse JSON results if jq is available
        if command -v jq &> /dev/null; then
            local success_count=$(jq '[.[] | select(.status == "SUCCESS")] | length' "$latest_result")
            local failed_count=$(jq '[.[] | select(.status == "FAILED")] | length' "$latest_result")
            
            echo -e "${BLUE}Test Results:${NC}"
            echo -e "  ${GREEN}✓ Successful: $success_count${NC}"
            echo -e "  ${RED}✗ Failed: $failed_count${NC}"
            echo ""
        fi
    else
        echo -e "${YELLOW}[!] No results file found${NC}"
    fi
    
    echo -e "${BLUE}[*] Next Steps:${NC}"
    echo "  1. Review results in: $output"
    echo "  2. Check screenshots directory"
    echo "  3. Generate final report using template"
    echo "  4. Document successful bypass techniques"
    echo ""
}

# Main function
main() {
    # Default values
    local url=""
    local payload="$PAYLOADS_DIR/webshells/php/simple_shell.php"
    local test_type="auto"
    local output=""
    
    # Parse arguments
    while [[ $# -gt 0 ]]; do
        case $1 in
            -u|--url)
                url="$2"
                shift 2
                ;;
            -p|--payload)
                payload="$2"
                shift 2
                ;;
            -t|--type)
                test_type="$2"
                shift 2
                ;;
            -o|--output)
                output="$2"
                shift 2
                ;;
            -h|--help)
                show_help
                exit 0
                ;;
            *)
                echo -e "${RED}[!] Unknown option: $1${NC}"
                show_help
                exit 1
                ;;
        esac
    done
    
    # Print banner
    print_banner
    
    # Setup environment
    setup_environment
    
    # Set output directory if not specified
    if [ -z "$output" ]; then
        output="$RESULTS_DIR"
    fi
    
    # Validate required parameters
    if [ -z "$url" ]; then
        echo -e "${RED}[!] Error: Target URL is required${NC}"
        echo ""
        show_help
        exit 1
    fi
    
    # Check dependencies
    check_dependencies
    
    # Run tests based on type
    case $test_type in
        auto)
            run_automated_tests "$url" "$payload" "$output"
            ;;
        polyglot)
            run_polyglot_tests "$url" "$output"
            ;;
        manual)
            run_manual_tests "$url"
            ;;
        all)
            run_automated_tests "$url" "$payload" "$output"
            echo ""
            run_polyglot_tests "$url" "$output"
            ;;
        *)
            echo -e "${RED}[!] Invalid test type: $test_type${NC}"
            show_help
            exit 1
            ;;
    esac
    
    # Generate summary
    if [ "$test_type" != "manual" ]; then
        generate_summary "$output"
    fi
    
    echo -e "${GREEN}[✓] Testing complete!${NC}"
    echo ""
}

# Run main function
main "$@"
