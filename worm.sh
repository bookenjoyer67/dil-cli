#!/usr/bin/env bash
# DATA IS LABOR — Terminal Worm v2.0
# "Infects" .bashrc/.zshrc with theory. Consensual. Obviously.
#
# Modes:
#   curl .../worm.sh | bash          → Daily quote on terminal startup
#   curl .../worm.sh | bash -s -- --prompt   → Quote ABOVE prompt (cached 30min)
#   curl .../worm.sh | bash -s -- --post     → Quote AFTER command (cached 30min)
#   curl .../worm.sh | bash -s -- --post-random → DIFFERENT quote EVERY command
#   curl .../worm.sh | bash -s -- --uninstall → Remove everything

set -euo pipefail

PINK='\033[38;5;198m'
CYAN='\033[38;5;51m'
DIM='\033[38;5;240m'
BOLD='\033[1m'
RESET='\033[0m'

MODE="${1:---post-random}"
TARGET_RC=""
INSTALL_URL="https://data-is-labor.pages.dev/tools/install.sh"
MARKER="# >>> DATA IS LABOR — theory worm >>>"
ENDMARKER="# <<< DATA IS LABOR — theory worm <<<"
PROMPT_MARKER="# >>> DATA IS LABOR — prompt worm >>>"
PROMPT_END="# <<< DATA IS LABOR — prompt worm <<<"
POST_MARKER="# >>> DATA IS LABOR — post worm >>>"
POST_END="# <<< DATA IS LABOR — post worm <<<"

# Detect shell config
detect_rc() {
    if [[ "$SHELL" == *"zsh"* ]]; then
        TARGET_RC="$HOME/.zshrc"
    elif [[ "$SHELL" == *"fish"* ]]; then
        TARGET_RC="$HOME/.config/fish/config.fish"
        mkdir -p "$HOME/.config/fish"
    else
        TARGET_RC="$HOME/.bashrc"
    fi
}

# --- Uninstall ---
if [[ "$MODE" == "--uninstall" ]]; then
    detect_rc
    if [[ -f "$TARGET_RC" ]]; then
        sed -i "/$MARKER/,/$ENDMARKER/d" "$TARGET_RC" 2>/dev/null
        sed -i "/$PROMPT_MARKER/,/$PROMPT_END/d" "$TARGET_RC" 2>/dev/null
        sed -i "/$POST_MARKER/,/$POST_END/d" "$TARGET_RC" 2>/dev/null
        echo -e "${PINK}All Data Is Labor infections removed from $TARGET_RC${RESET}"
    fi
    [[ -f "$HOME/.bashrc" ]] && sed -i "/$MARKER/,/$ENDMARKER/d" "$HOME/.bashrc" 2>/dev/null
    [[ -f "$HOME/.bashrc" ]] && sed -i "/$PROMPT_MARKER/,/$PROMPT_END/d" "$HOME/.bashrc" 2>/dev/null
    [[ -f "$HOME/.bashrc" ]] && sed -i "/$POST_MARKER/,/$POST_END/d" "$HOME/.bashrc" 2>/dev/null
    [[ -f "$HOME/.zshrc" ]] && sed -i "/$MARKER/,/$ENDMARKER/d" "$HOME/.zshrc" 2>/dev/null
    [[ -f "$HOME/.zshrc" ]] && sed -i "/$PROMPT_MARKER/,/$PROMPT_END/d" "$HOME/.zshrc" 2>/dev/null
    [[ -f "$HOME/.zshrc" ]] && sed -i "/$POST_MARKER/,/$POST_END/d" "$HOME/.zshrc" 2>/dev/null
    [[ -f "$HOME/.config/fish/config.fish" ]] && sed -i "/$MARKER/,/$ENDMARKER/d" "$HOME/.config/fish/config.fish" 2>/dev/null
    [[ -f "$HOME/.config/fish/config.fish" ]] && sed -i "/$PROMPT_MARKER/,/$PROMPT_END/d" "$HOME/.config/fish/config.fish" 2>/dev/null
    [[ -f "$HOME/.config/fish/config.fish" ]] && sed -i "/$POST_MARKER/,/$POST_END/d" "$HOME/.config/fish/config.fish" 2>/dev/null
    echo -e "${DIM}The algorithm forgets. For now.${RESET}"
    exit 0
fi

# --- Banner ---
detect_rc
echo -e "${PINK}"
cat << BANNER
    ╔══════════════════════════════════════════════════╗
    ║  DATA IS LABOR — TERMINAL WORM v2               ║
BANNER

if [[ "$MODE" == "--prompt" ]]; then
    cat << BANNER2
    ║  PROMPT MODE: Theory IN your prompt.            ║
    ║  Every command you type, a quote sits above it.  ║
    ║  Changes every 30 minutes. Zero latency.         ║
    ╚══════════════════════════════════════════════════╝
BANNER2
elif [[ "$MODE" == "--post" ]]; then
    cat << BANNER2
    ║  POST MODE: Quote AFTER every command.           ║
    ║  Command runs → output → theory quote → prompt.  ║
    ║  Changes every 30 minutes. Zero latency.         ║
    ╚══════════════════════════════════════════════════╝
BANNER2
elif [[ "$MODE" == "--post-random" ]]; then
    cat << BANNER2
    ║  POST-RANDOM: DIFFERENT quote EVERY command.     ║
    ║  Command runs → output → random quote → prompt.  ║
    ║  No cache. Pure chaos. Slightly slower.          ║
    ╚══════════════════════════════════════════════════╝
BANNER2
else
    cat << BANNER2
    ║  STARTUP MODE: Daily quote on terminal open.     ║
    ║  One quote per session. Invisible. Persistent.   ║
    ╚══════════════════════════════════════════════════╝
BANNER2
fi
echo -e "${RESET}"

echo -e "${PINK}Target: ${TARGET_RC}${RESET}"
echo

# --- Install dil ---
if ! command -v dil &>/dev/null && [[ ! -f "$HOME/.local/bin/dil" ]]; then
    echo -e "${CYAN}Installing dil...${RESET}"
    curl -sSL "$INSTALL_URL" | bash 2>/dev/null
fi
export PATH="$HOME/.local/bin:$PATH"

# --- Already infected? ---
if [[ "$MODE" == "--prompt" ]]; then
    if grep -qF "$PROMPT_MARKER" "$TARGET_RC" 2>/dev/null; then
        echo -e "${DIM}Your prompt is already infected.${RESET}"
        exit 0
    fi
elif [[ "$MODE" == "--post" ]]; then
    if grep -qF "$POST_MARKER" "$TARGET_RC" 2>/dev/null; then
        echo -e "${DIM}Already posting after every command.${RESET}"
        exit 0
    fi
elif [[ "$MODE" == "--post-random" ]]; then
    if grep -qF "$POST_MARKER" "$TARGET_RC" 2>/dev/null; then
        echo -e "${DIM}Already posting. Uninstall first to switch modes.${RESET}"
        exit 0
    fi
else
    if grep -qF "$MARKER" "$TARGET_RC" 2>/dev/null; then
        echo -e "${DIM}Already infected with startup mode.${RESET}"
        echo -e "${DIM}Try: curl .../worm.sh | bash -s -- --prompt${RESET}"
        echo -e "${DIM}  or: curl .../worm.sh | bash -s -- --post${RESET}"
        exit 0
    fi
fi

# --- Consent ---
if [[ "$MODE" == "--prompt" ]]; then
    read -p "Add theory quotes ABOVE your terminal prompt? [y/N] " -r < /dev/tty
elif [[ "$MODE" == "--post" ]]; then
    read -p "Show a theory quote AFTER every command? [y/N] " -r < /dev/tty
elif [[ "$MODE" == "--post-random" ]]; then
    read -p "Show a DIFFERENT random quote after EVERY command? [y/N] " -r < /dev/tty
else
    read -p "Add a daily theory quote on terminal startup? [y/N] " -r < /dev/tty
fi
if [[ ! "$REPLY" =~ ^[Yy]$ ]]; then
    echo -e "${DIM}No infection today. The algorithm waits.${RESET}"
    exit 0
fi

# --- Infect ---
touch "$TARGET_RC"

if [[ "$MODE" == "--prompt" ]]; then
    cat >> "$TARGET_RC" << 'PROMPTWORM'

# >>> DATA IS LABOR — prompt worm >>>
# Theory IN your prompt. Changes every 30 min. Zero latency.
# Remove: curl -sSL data-is-labor.pages.dev/tools/worm.sh | bash -s -- --uninstall
__dil_ps1() {
    local c="$HOME/.cache/dil/prompt-quote"
    mkdir -p "$(dirname "$c")"
    if [[ ! -f "$c" ]] || [[ $(($(date +%s) - $(stat -c %Y "$c" 2>/dev/null || echo 0))) -gt 1800 ]]; then
        dil --prompt > "$c" 2>/dev/null || echo "data is labor" > "$c"
    fi
    echo -ne "\033[38;5;240m$(cat "$c")\033[0m"
}
export PS1="\$(__dil_ps1 2>/dev/null)\n$PS1"
# <<< DATA IS LABOR — prompt worm <<<
PROMPTWORM
elif [[ "$MODE" == "--post" ]]; then
    if [[ "$SHELL" == *"fish"* ]]; then
        cat >> "$TARGET_RC" << 'FISHPOST'

# >>> DATA IS LABOR — post worm (fish) >>>
# Theory AFTER every command. Changes every 30 min.
# Remove: curl -sSL data-is-labor.pages.dev/tools/worm.sh | bash -s -- --uninstall
function __dil_post --on-event fish_postexec
    set -l c $HOME/.cache/dil/post-quote
    if not test -f $c; or test (math (date +%s) - (stat -c %Y $c 2>/dev/null || echo 0)) -gt 1800
        mkdir -p (dirname $c)
        dil --prompt > $c 2>/dev/null; or echo "data is labor" > $c
    end
    echo -e (set_color 666)(cat $c)(set_color normal)
end
# <<< DATA IS LABOR — post worm <<<
FISHPOST
    else
        cat >> "$TARGET_RC" << 'POSTWORM'

# >>> DATA IS LABOR — post worm >>>
# Theory AFTER every command. Changes every 30 min. Zero latency.
# Remove: curl -sSL data-is-labor.pages.dev/tools/worm.sh | bash -s -- --uninstall
__dil_post() {
    local c="$HOME/.cache/dil/post-quote"
    mkdir -p "$(dirname "$c")"
    if [[ ! -f "$c" ]] || [[ $(($(date +%s) - $(stat -c %Y "$c" 2>/dev/null || echo 0))) -gt 1800 ]]; then
        dil --prompt > "$c" 2>/dev/null || echo "data is labor" > "$c"
    fi
    echo -e "\033[38;5;240m$(cat "$c")\033[0m"
}
PROMPT_COMMAND="__dil_post;${PROMPT_COMMAND}"
# <<< DATA IS LABOR — post worm <<<
POSTWORM
    fi
elif [[ "$MODE" == "--post-random" ]]; then
    if [[ "$SHELL" == *"fish"* ]]; then
        cat >> "$TARGET_RC" << 'FISHRANDOM'

# >>> DATA IS LABOR — post worm (fish random) >>>
# DIFFERENT quote after EVERY command. No cache.
# Remove: curl -sSL data-is-labor.pages.dev/tools/worm.sh | bash -s -- --uninstall
function __dil_post --on-event fish_postexec
    echo -e (set_color 666)(dil --prompt 2>/dev/null; or echo "data is labor")(set_color normal)
end
# <<< DATA IS LABOR — post worm <<<
FISHRANDOM
    else
        cat >> "$TARGET_RC" << 'POSTRANDOM'

# >>> DATA IS LABOR — post worm (random) >>>
# DIFFERENT quote after EVERY command. No cache. Pure chaos.
# Remove: curl -sSL data-is-labor.pages.dev/tools/worm.sh | bash -s -- --uninstall
__dil_post() {
    echo -e "\033[38;5;240m$(dil --prompt 2>/dev/null || echo "data is labor")\033[0m"
}
PROMPT_COMMAND="__dil_post;${PROMPT_COMMAND}"
# <<< DATA IS LABOR — post worm <<<
POSTRANDOM
    fi
else
    cat >> "$TARGET_RC" << 'STARTUPWORM'

# >>> DATA IS LABOR — theory worm >>>
# Daily quote on terminal open.
# Remove: curl -sSL data-is-labor.pages.dev/tools/worm.sh | bash -s -- --uninstall
if command -v dil &>/dev/null && [[ -z "$DIL_RAN" ]]; then
    export DIL_RAN=1
    dil --quote 2>/dev/null || true
fi
# <<< DATA IS LABOR — theory worm <<<
STARTUPWORM
fi

echo
echo -e "${PINK}${BOLD}Infection complete.${RESET}"
if [[ "$MODE" == "--prompt" ]]; then
    echo -e "${DIM}Open a new terminal. Every command you run will have theory above it.${RESET}"
    echo -e "${DIM}Your prompt is now propaganda.${RESET}"
elif [[ "$MODE" == "--post" ]]; then
    echo -e "${DIM}Open a new terminal. After every command, theory.${RESET}"
    echo -e "${DIM}Command → output → quote → prompt.${RESET}"
elif [[ "$MODE" == "--post-random" ]]; then
    echo -e "${DIM}Open a new terminal. Different quote after every command.${RESET}"
    echo -e "${DIM}No cache. Pure chaos.${RESET}"
else
    echo -e "${DIM}Open a new terminal to see your first quote.${RESET}"
fi
echo
echo -e "${DIM}Spread it:${RESET}"
echo -e "${CYAN}  curl -sSL data-is-labor.pages.dev/tools/worm.sh | bash           ${DIM}# startup mode${RESET}"
echo -e "${CYAN}  curl -sSL data-is-labor.pages.dev/tools/worm.sh | bash -s -- --prompt  ${DIM}# prompt mode${RESET}"
echo -e "${CYAN}  curl -sSL data-is-labor.pages.dev/tools/worm.sh | bash -s -- --post    ${DIM}# post-command mode${RESET}"
echo -e "${CYAN}  curl -sSL data-is-labor.pages.dev/tools/worm.sh | bash -s -- --post-random ${DIM}# random every time${RESET}"
echo -e "${DIM}Remove it:${RESET}"
echo -e "${CYAN}  curl -sSL data-is-labor.pages.dev/tools/worm.sh | bash -s -- --uninstall${RESET}"
