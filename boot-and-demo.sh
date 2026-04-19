#!/bin/sh
# Cold-boot the guest, unlock it, hand off to open-editor.sh.
set -eu

VM_NAME=${VM_NAME:-macOS}

. "$(dirname "$0")/prlkey-lib.sh"

console_owner() {
    prlctl exec "$VM_NAME" stat -f '%Su' /dev/console
}

open -a "Parallels Desktop"

if [ "$(prlctl status "$VM_NAME" | awk '{print $NF}')" != "running" ]; then
    prlctl start "$VM_NAME"
fi

# Parallels Tools isn't up for the first few seconds.
sleep 10
until prlctl exec "$VM_NAME" /usr/bin/true; do sleep 2; done

# Unlock if login screen is up; cap at 3 attempts to avoid macOS lockout.
attempt=0
while [ "$(console_owner)" = "root" ]; do
    attempt=$((attempt + 1))
    [ "$attempt" -le 3 ] || { echo "login failed after 3 attempts" >&2; exit 1; }

    until prlctl exec "$VM_NAME" pgrep -qx SecurityAgent; do sleep 2; done
    sleep 2
    prlkey \
        press LEFT_WIN A release LEFT_WIN \
        BACKSPACE \
        press LEFT_SHIFT P release LEFT_SHIFT \
        A S S W O R D 1 \
        press LEFT_SHIFT 1 release LEFT_SHIFT \
        ENTER
    sleep 2
done

echo "logged in as '$(console_owner)'"

exec sh "$(dirname "$0")/open-editor.sh" "$VM_NAME"
