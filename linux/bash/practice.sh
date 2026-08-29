#!/bin/bash
# -------------------------------------------------------------------
# Script Name:  myscript.sh
# Description:  The universal blueprint framework for Bash scripts
# -------------------------------------------------------------------

# 1. FAIL SAFE: Exit immediately if any command fails or a variable is unset
set -euo pipefail

# 2. VARIABLES: Store data here (No spaces around the '=' sign!)
TARGET_DIR="$1"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

# 3. LOGIC & EXECUTION: Your actual automation tasks go here
echo "Starting automation task at ${TIMESTAMP}..."