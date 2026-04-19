#!/bin/sh
# OCR the guest screen, check the demo output, then shut down.
set -eu

VM_NAME=${1:-${VM_NAME:-macOS}}
EXPECT=${EXPECT:-Password1!}
SHOT=${SHOT:-/tmp/prlkey-verify.png}

SCRIPT_DIR=$(dirname "$0")
. "$SCRIPT_DIR/prlkey-lib.sh"

RED=$(printf '\033[1;31m'); GREEN=$(printf '\033[1;32m'); RESET=$(printf '\033[0m')

while prlctl exec "$VM_NAME" pgrep -qx zsh; do
    sleep 2
done

prlctl capture "$VM_NAME" --file "$SHOT"

# JXA console.log writes to stderr.
ocr_output=$(osascript -l JavaScript "$SCRIPT_DIR/ocr.js" "$SHOT" 2>&1)

fail() { printf '%sFAILED:%s %s\n%s\n' "$RED" "$RESET" "$1" "$ocr_output" >&2; exit 1; }

today=$(date -I)
case "$ocr_output" in
    *"$today"*) ;;
    *) fail "today's date $today not in OCR — screenshot is stale or demo never landed" ;;
esac
case "$ocr_output" in
    *"$EXPECT"*) ;;
    *) fail "'$EXPECT' not in OCR" ;;
esac

printf '%sverified:%s %s and %s are in OCR\n' "$GREEN" "$RESET" "$today" "'$EXPECT'"

activate_parallels
prlkey press LEFT_WIN Q release LEFT_WIN
prlctl stop "$VM_NAME"
