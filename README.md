# prlkey

Minimal shell wrapper around `prlctl send-key-event` for driving Parallels virtual machines by keyboard.

The raw interface is low level: Parallels keycodes only, no text, no aliases, layout-dependent output, and silent drops on back-to-back events. `prlkey` papers over those edges with readable key names, a stream-of-tokens call style, and a per-event delay.

## What's in the repo

- `prlkey-lib.sh` — the library (keycode table and the `prlkey` stream function)
- demo scripts that cold-boot a macOS guest, drive a Terminal session end to end, and verify the result via OCR before shutting down
- `ocr.js` — JXA wrapper around macOS Vision OCR

## Layout sensitivity

`prlkey` sends key events, not text. What character appears depends on the guest's keyboard layout and modifier state — `PRL_KEY_A` types `a` on QWERTY but `q` on AZERTY.

## The `prlkey` function

Source `prlkey-lib.sh`, set `$VM_NAME` (or omit it when exactly one VM is running), then call `prlkey` with a stream of tokens:

- `press <KEY>` — press and hold
- `release <KEY>` — release
- `string <TEXT>` — type printable ASCII characters using a US QWERTY key mapping, wrapping shifted characters in `press LEFT_SHIFT` / `release LEFT_SHIFT`
- `<KEY>` — tap (press + release)

Keys are `PRL_KEY_*` names or their prefix-stripped form (`PRL_KEY_ENTER` or `ENTER`). No aliases: no `SHIFT` (use `LEFT_SHIFT`), no `CMD` (use `LEFT_WIN`), no `/` (use `SLASH`).

Modifiers are keys — `press` and `release` them like any other. Held modifiers span taps:

```sh
# vim exit: hold LEFT_SHIFT across both Zs
prlkey press LEFT_SHIFT Z Z release LEFT_SHIFT

# Password1! (explicit events, or via string)
prlkey press LEFT_SHIFT P release LEFT_SHIFT A S S W O R D 1 press LEFT_SHIFT 1 release LEFT_SHIFT
prlkey string "Password1!"
prlkey string "Password1!" ENTER

# cmd-shift-Q - ⌘⇧Q - Log Out on a Mac
prlkey press LEFT_WIN press LEFT_SHIFT Q release LEFT_SHIFT release LEFT_WIN
```

Each call emits one [`prlctl send-key-event -j`](https://docs.parallels.com/parallels-desktop-developers-guide/command-line-interface-utility/manage-virtual-machines-from-cli/general-virtual-machine-management/send-a-keyboard-event-to-a-virtual-machine) with a JSON array — one fork per stream, not per key. Each event carries a delay so the guest keyboard queue doesn't drop events.

## Requirements

- Parallels Desktop
- `prlctl` available on `PATH`
- macOS host (AppleScript activation helpers and the Vision OCR script are macOS-only)
- a running guest VM
- known guest keyboard layout

