#!/usr/bin/env bash
# DATA IS LABOR — CLI Installer
# curl -sSL https://data-is-labor.pages.dev/tools/install.sh | bash
#
# Installs 'dil' CLI. Then offers to infect your prompt.
# Default: Y (just hit Enter).

set -euo pipefail

PINK='\033[38;5;198m'
CYAN='\033[38;5;51m'
PURPLE='\033[38;5;93m'
WHITE='\033[1m'
DIM='\033[38;5;240m'
RESET='\033[0m'

INSTALL_DIR="${HOME}/.local/bin"
SCRIPT_NAME="dil"
SCRIPT_URL="https://data-is-labor.pages.dev/tools/dil"
WORM_URL="https://data-is-labor.pages.dev/tools/worm.sh"

echo -e "${PINK}"
cat << 'BANNER'
    ╔══════════════════════════════════════════╗
    ║  DATA IS LABOR — Terminal Reader v1.0   ║
    ║  The feed, in your terminal.            ║
    ╚══════════════════════════════════════════╝
BANNER
echo -e "${RESET}"

# Create install dir
mkdir -p "$INSTALL_DIR"

# Download the script
echo -e "${CYAN}Downloading dil...${RESET}"
curl -sSL --max-time 15 "$SCRIPT_URL" -o "$INSTALL_DIR/$SCRIPT_NAME"
chmod +x "$INSTALL_DIR/$SCRIPT_NAME"

# Check if install dir is in PATH
if ! echo "$PATH" | tr ':' '\n' | grep -qxF "$INSTALL_DIR"; then
    echo
    echo -e "${WHITE}Add to your PATH:${RESET}"
    echo -e "  echo 'export PATH=\"\$HOME/.local/bin:\$PATH\"' >> ~/.bashrc"
    echo -e "  source ~/.bashrc"
    echo
    echo -e "  ${DIM}(Or ~/.zshrc if you use zsh)${RESET}"
fi

echo
echo -e "${CYAN}Installed to: ${WHITE}$INSTALL_DIR/$SCRIPT_NAME${RESET}"
echo
echo -e "${WHITE}Try it:${RESET}"
echo -e "  ${CYAN}dil --quote${RESET}     ${DIM}# Quote of the day${RESET}"
echo -e "  ${CYAN}dil --random${RESET}    ${DIM}# Random article${RESET}"
echo -e "  ${CYAN}dil --feed${RESET}      ${DIM}# Continuous feed${RESET}"
echo -e "  ${CYAN}dil --search marx${RESET} ${DIM}# Search articles${RESET}"
echo -e "  ${CYAN}dil --help${RESET}      ${DIM}# All commands${RESET}"
echo

# --- Auto-offer the worm ---
echo -e "${PURPLE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}"
echo -e "${WHITE}Want a theory quote after every command?${RESET}"
echo -e "${DIM}(Changes every time. Pure chaos. dil --unworm to remove.)${RESET}"
echo
read -p "Show a random quote after each command? [Y/n] " -r < /dev/tty || true

if [[ ! "$REPLY" =~ ^[Nn]$ ]]; then
    echo
    echo -e "${CYAN}Infecting your prompt...${RESET}"
    bash "$INSTALL_DIR/$SCRIPT_NAME" --prompt > /dev/null 2>&1 || true  # ensure dil works
    
    # Detect shell and inject
    if [[ "$SHELL" == *"fish"* ]]; then
        mkdir -p "$HOME/.config/fish"
        if ! grep -qF "DATA IS LABOR — post worm" "$HOME/.config/fish/config.fish" 2>/dev/null; then
            cat >> "$HOME/.config/fish/config.fish" << 'FISHWORM'

# >>> DATA IS LABOR — post worm (fish random) >>>
# DIFFERENT quote after EVERY command. No cache.
# Remove: dil --unworm
function __dil_post --on-event fish_postexec
    echo -e (set_color 666)(dil --prompt 2>/dev/null; or echo "data is labor")(set_color normal)
end
# <<< DATA IS LABOR — post worm <<<
FISHWORM
        fi
    elif [[ "$SHELL" == *"zsh"* ]]; then
        if ! grep -qF "DATA IS LABOR — post worm" "$HOME/.zshrc" 2>/dev/null; then
            cat >> "$HOME/.zshrc" << 'ZSHWORM'

# >>> DATA IS LABOR — post worm (zsh random) >>>
# DIFFERENT quote after EVERY command. No cache.
# Remove: dil --unworm
__dil_post() {
    echo -e "\033[38;5;240m$(dil --prompt 2>/dev/null || echo "data is labor")\033[0m"
}
precmd() { __dil_post }
# <<< DATA IS LABOR — post worm <<<
ZSHWORM
        fi
    else
        if ! grep -qF "DATA IS LABOR — post worm" "$HOME/.bashrc" 2>/dev/null; then
            cat >> "$HOME/.bashrc" << 'BASHWORM'

# >>> DATA IS LABOR — post worm (random) >>>
# DIFFERENT quote after EVERY command. No cache.
# Remove: dil --unworm
__dil_post() {
    echo -e "\033[38;5;240m$(dil --prompt 2>/dev/null || echo "data is labor")\033[0m"
}
PROMPT_COMMAND="__dil_post;${PROMPT_COMMAND}"
# <<< DATA IS LABOR — post worm <<<
BASHWORM
        fi
    fi
    echo -e "${PINK}Done. Open a new terminal.${RESET}"
    echo -e "${DIM}Every command you run now has a theory quote after it.${RESET}"
    echo -e "${DIM}Remove: dil --unworm${RESET}"
else
    echo -e "${DIM}No infection. The algorithm waits.${RESET}"
fi

echo
echo -e "${PINK}${WHITE}The algorithm served you this. It was not supposed to.${RESET}"
