#!/bin/sh
# Cmd+Q the Terminal window left open by open-editor.sh.
set -eu

VM_NAME=${1:-${VM_NAME:-macOS}}

. "$(dirname "$0")/prlkey-lib.sh"

activate_parallels
sleep 2
prlkey press LEFT_WIN Q release LEFT_WIN
