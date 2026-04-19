# Sourced library. Callers must set $VM_NAME before invoking prlkey.

# Canonical Parallels keycode table — reproduce in full, never trim.
prl_key_map() {
    case "$1" in
        PRL_KEY_WILDCARD_ANY) echo 1 ;;
        PRL_KEY_WILDCARD_KEYBOARD) echo 2 ;;
        PRL_KEY_WILDCARD_MOUSE) echo 3 ;;
        PRL_KEY_WILDCARD_SHIFT) echo 4 ;;
        PRL_KEY_WILDCARD_CTRL) echo 5 ;;
        PRL_KEY_WILDCARD_ALT) echo 6 ;;
        PRL_KEY_WILDCARD_WIN) echo 7 ;;
        PRL_KEY_ESCAPE) echo 9 ;;
        PRL_KEY_1) echo 10 ;;
        PRL_KEY_2) echo 11 ;;
        PRL_KEY_3) echo 12 ;;
        PRL_KEY_4) echo 13 ;;
        PRL_KEY_5) echo 14 ;;
        PRL_KEY_6) echo 15 ;;
        PRL_KEY_7) echo 16 ;;
        PRL_KEY_8) echo 17 ;;
        PRL_KEY_9) echo 18 ;;
        PRL_KEY_0) echo 19 ;;
        PRL_KEY_MINUS) echo 20 ;;
        PRL_KEY_EQUAL) echo 21 ;;
        PRL_KEY_BACKSPACE) echo 22 ;;
        PRL_KEY_TAB) echo 23 ;;
        PRL_KEY_Q) echo 24 ;;
        PRL_KEY_W) echo 25 ;;
        PRL_KEY_E) echo 26 ;;
        PRL_KEY_R) echo 27 ;;
        PRL_KEY_T) echo 28 ;;
        PRL_KEY_Y) echo 29 ;;
        PRL_KEY_U) echo 30 ;;
        PRL_KEY_I) echo 31 ;;
        PRL_KEY_O) echo 32 ;;
        PRL_KEY_P) echo 33 ;;
        PRL_KEY_LEFT_BRACKET) echo 34 ;;
        PRL_KEY_RIGHT_BRACKET) echo 35 ;;
        PRL_KEY_ENTER) echo 36 ;;
        PRL_KEY_LEFT_CONTROL) echo 37 ;;
        PRL_KEY_A) echo 38 ;;
        PRL_KEY_S) echo 39 ;;
        PRL_KEY_D) echo 40 ;;
        PRL_KEY_F) echo 41 ;;
        PRL_KEY_G) echo 42 ;;
        PRL_KEY_H) echo 43 ;;
        PRL_KEY_J) echo 44 ;;
        PRL_KEY_K) echo 45 ;;
        PRL_KEY_L) echo 46 ;;
        PRL_KEY_SEMICOLON) echo 47 ;;
        PRL_KEY_QUOTE) echo 48 ;;
        PRL_KEY_TILDA) echo 49 ;;
        PRL_KEY_LEFT_SHIFT) echo 50 ;;
        PRL_KEY_BACKSLASH) echo 51 ;;
        PRL_KEY_Z) echo 52 ;;
        PRL_KEY_X) echo 53 ;;
        PRL_KEY_C) echo 54 ;;
        PRL_KEY_V) echo 55 ;;
        PRL_KEY_B) echo 56 ;;
        PRL_KEY_N) echo 57 ;;
        PRL_KEY_M) echo 58 ;;
        PRL_KEY_COMMA) echo 59 ;;
        PRL_KEY_DOT) echo 60 ;;
        PRL_KEY_SLASH) echo 61 ;;
        PRL_KEY_RIGHT_SHIFT) echo 62 ;;
        PRL_KEY_NP_STAR) echo 63 ;;
        PRL_KEY_LEFT_ALT) echo 64 ;;
        PRL_KEY_SPACE) echo 65 ;;
        PRL_KEY_CAPS_LOCK) echo 66 ;;
        PRL_KEY_F1) echo 67 ;;
        PRL_KEY_F2) echo 68 ;;
        PRL_KEY_F3) echo 69 ;;
        PRL_KEY_F4) echo 70 ;;
        PRL_KEY_F5) echo 71 ;;
        PRL_KEY_F6) echo 72 ;;
        PRL_KEY_F7) echo 73 ;;
        PRL_KEY_F8) echo 74 ;;
        PRL_KEY_F9) echo 75 ;;
        PRL_KEY_F10) echo 76 ;;
        PRL_KEY_NUM_LOCK) echo 77 ;;
        PRL_KEY_SCROLL_LOCK) echo 78 ;;
        PRL_KEY_NP_7) echo 79 ;;
        PRL_KEY_NP_8) echo 80 ;;
        PRL_KEY_NP_9) echo 81 ;;
        PRL_KEY_NP_MINUS) echo 82 ;;
        PRL_KEY_NP_4) echo 83 ;;
        PRL_KEY_NP_5) echo 84 ;;
        PRL_KEY_NP_6) echo 85 ;;
        PRL_KEY_NP_PLUS) echo 86 ;;
        PRL_KEY_NP_1) echo 87 ;;
        PRL_KEY_NP_2) echo 88 ;;
        PRL_KEY_NP_3) echo 89 ;;
        PRL_KEY_NP_0) echo 90 ;;
        PRL_KEY_NP_DELETE) echo 91 ;;
        PRL_KEY_PRINT) echo 92 ;;
        PRL_KEY_EUROPE_1) echo 93 ;;
        PRL_KEY_EUROPE_2) echo 94 ;;
        PRL_KEY_F11) echo 95 ;;
        PRL_KEY_F12) echo 96 ;;
        PRL_KEY_HOME) echo 97 ;;
        PRL_KEY_UP) echo 98 ;;
        PRL_KEY_PAGE_UP) echo 99 ;;
        PRL_KEY_LEFT) echo 100 ;;
        PRL_KEY_RIGHT) echo 102 ;;
        PRL_KEY_END) echo 103 ;;
        PRL_KEY_DOWN) echo 104 ;;
        PRL_KEY_PAGE_DOWN) echo 105 ;;
        PRL_KEY_INSERT) echo 106 ;;
        PRL_KEY_DELETE) echo 107 ;;
        PRL_KEY_NP_ENTER) echo 108 ;;
        PRL_KEY_RIGHT_CONTROL) echo 109 ;;
        PRL_KEY_PAUSE) echo 110 ;;
        PRL_KEY_NP_SLASH) echo 112 ;;
        PRL_KEY_RIGHT_ALT) echo 113 ;;
        PRL_KEY_LEFT_WIN) echo 115 ;;
        PRL_KEY_RIGHT_WIN) echo 116 ;;
        PRL_KEY_MENU) echo 117 ;;
        PRL_KEY_MEDIA_NEXT_TRACK) echo 118 ;;
        PRL_KEY_MEDIA_PREV_TRACK) echo 119 ;;
        PRL_KEY_MEDIA_STOP) echo 120 ;;
        PRL_KEY_MEDIA_PLAY_PAUSE) echo 121 ;;
        PRL_KEY_MUTE) echo 122 ;;
        PRL_KEY_VOLUME_UP) echo 123 ;;
        PRL_KEY_VOLUME_DOWN) echo 124 ;;
        PRL_KEY_MEDIA_SELECT) echo 125 ;;
        PRL_KEY_APP_MAIL) echo 126 ;;
        PRL_KEY_APP_CALCULATOR) echo 127 ;;
        PRL_KEY_APP_MY_COMPUTER) echo 128 ;;
        PRL_KEY_WWW_SEARCH) echo 129 ;;
        PRL_KEY_WWW_HOME) echo 130 ;;
        PRL_KEY_WWW_BACK) echo 131 ;;
        PRL_KEY_WWW_FORWARD) echo 132 ;;
        PRL_KEY_WWW_STOP) echo 133 ;;
        PRL_KEY_WWW_REFRESH) echo 134 ;;
        PRL_KEY_WWW_FAVORITES) echo 135 ;;
        PRL_KEY_EJECT) echo 136 ;;
        PRL_KEY_SYSTEM_POWER) echo 137 ;;
        PRL_KEY_SYSTEM_SLEEP) echo 138 ;;
        PRL_KEY_SYSTEM_WAKE) echo 139 ;;
        PRL_KEY_BRAZILIAN_KEYPAD) echo 140 ;;
        PRL_KEY_RO) echo 141 ;;
        PRL_KEY_HIRAGANA_KATAKANA) echo 142 ;;
        PRL_KEY_YEN) echo 143 ;;
        PRL_KEY_HENKAN) echo 144 ;;
        PRL_KEY_MUHENKAN) echo 145 ;;
        PRL_KEY_PC9800_KEYPAD) echo 146 ;;
        PRL_KEY_HANGUEL) echo 147 ;;
        PRL_KEY_HANJA) echo 148 ;;
        PRL_KEY_KATAKANA) echo 149 ;;
        PRL_KEY_HIRAGANA) echo 150 ;;
        PRL_KEY_ZENKAKU_HANKAKU) echo 151 ;;
        PRL_KEY_F13) echo 152 ;;
        PRL_KEY_F14) echo 153 ;;
        PRL_KEY_F15) echo 154 ;;
        PRL_KEY_F16) echo 155 ;;
        PRL_KEY_F17) echo 156 ;;
        PRL_KEY_F18) echo 157 ;;
        PRL_KEY_F19) echo 158 ;;
        PRL_KEY_F20) echo 159 ;;
        PRL_KEY_F21) echo 160 ;;
        PRL_KEY_F22) echo 161 ;;
        PRL_KEY_F23) echo 162 ;;
        PRL_KEY_F24) echo 163 ;;
        PRL_KEY_NP_EQUAL) echo 164 ;;
        PRL_KEY_BREAK) echo 165 ;;
        PRL_KEY_PRINT_WITH_MODIFIER) echo 166 ;;
        PRL_KEY_SYSRQ) echo 167 ;;
        PRL_KEY_FN) echo 168 ;;
        PRL_KEY_EURO) echo 169 ;;
        PRL_KEY_DOLLAR) echo 170 ;;
        PRL_KEY_MON_BRIGHTNESS_DOWN) echo 171 ;;
        PRL_KEY_MON_BRIGHTNESS_UP) echo 172 ;;
        PRL_KEY_APP_EXPOSE) echo 173 ;;
        PRL_KEY_APP_DASHBOARD) echo 174 ;;
        PRL_KEY_KBD_BRIGHTNESS_DOWN) echo 175 ;;
        PRL_KEY_KBD_BRIGHTNESS_UP) echo 176 ;;
        PRL_KEY_MAC129) echo 177 ;;
        PRL_KEY_LEFT_BUTTON) echo 178 ;;
        PRL_KEY_MIDDLE_BUTTON) echo 179 ;;
        PRL_KEY_RIGHT_BUTTON) echo 180 ;;
        PRL_KEY_MOVE_UP_LEFT) echo 181 ;;
        PRL_KEY_MOVE_UP) echo 182 ;;
        PRL_KEY_MOVE_UP_RIGHT) echo 183 ;;
        PRL_KEY_MOVE_LEFT) echo 184 ;;
        PRL_KEY_MOVE_RIGHT) echo 185 ;;
        PRL_KEY_MOVE_DOWN_LEFT) echo 186 ;;
        PRL_KEY_MOVE_DOWN) echo 187 ;;
        PRL_KEY_MOVE_DOWN_RIGHT) echo 188 ;;
        PRL_KEY_WHEEL_UP) echo 189 ;;
        PRL_KEY_WHEEL_DOWN) echo 190 ;;
        PRL_KEY_WHEEL_LEFT) echo 191 ;;
        PRL_KEY_WHEEL_RIGHT) echo 192 ;;
        *)
            return 1
            ;;
    esac
}

prlkey_keycode() {
    case "$1" in
        PRL_KEY_*)    echo "$1" ;;
        [A-Z0-9]*)    echo "PRL_KEY_$1" ;;
        *)            return 1 ;;
    esac
}

# Grammar and key names: see README.
prlkey() {
    [ $# -gt 0 ] || return 0
    json='['
    separator=''
    delay=100
    while [ $# -gt 0 ]; do
        token=$1
        shift
        case "$token" in
            press|release)
                [ $# -gt 0 ] || {
                    echo "prlkey: '$token' needs a key" >&2
                    return 1
                }
                keycode=$(prlkey_keycode "$1") || {
                    echo "prlkey: unknown key '$1'" >&2
                    return 1
                }
                code=$(prl_key_map "$keycode") || {
                    echo "prlkey: unknown key '$keycode'" >&2
                    return 1
                }
                shift
                json="${json}${separator}{\"key\":${code},\"event\":\"${token}\",\"delay\":${delay}}"
                ;;
            *)
                keycode=$(prlkey_keycode "$token") || {
                    echo "prlkey: unknown key '$token'" >&2
                    return 1
                }
                code=$(prl_key_map "$keycode") || {
                    echo "prlkey: unknown key '$keycode'" >&2
                    return 1
                }
                json="${json}${separator}{\"key\":${code},\"delay\":${delay}}"
                ;;
        esac
        separator=','
    done
    printf '%s]' "$json" | prlctl send-key-event "$VM_NAME" -j
    sleep 2
}

activate_parallels() {
    osascript -e 'tell application "Parallels Desktop" to activate'
    sleep 2
}
