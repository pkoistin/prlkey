#!/bin/sh
# Spotlight → Terminal → vi-dance → cat/rm/date → exit → hand off to verify.
set -eu

VM_NAME=${1:-${VM_NAME:-macOS}}

. "$(dirname "$0")/prlkey-lib.sh"

activate_parallels

prlkey press LEFT_WIN SPACE release LEFT_WIN
prlkey T E R M I N A L
prlkey ENTER

prlkey V I
prlkey SPACE SLASH T M P SLASH F O O ENTER

prlkey I
prlkey press LEFT_SHIFT P release LEFT_SHIFT A S S W O R D 1 press LEFT_SHIFT 1 release LEFT_SHIFT
prlkey ESCAPE

prlkey press LEFT_SHIFT Z Z release LEFT_SHIFT

prlkey C A T SPACE SLASH T M P SLASH F O O ENTER
prlkey R M SPACE SLASH T M P SLASH F O O ENTER
prlkey D A T E SPACE MINUS press LEFT_SHIFT I release LEFT_SHIFT N S ENTER
prlkey E X I T ENTER

exec sh "$(dirname "$0")/verify-and-shutdown.sh" "$VM_NAME"
