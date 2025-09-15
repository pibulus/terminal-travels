#!/usr/bin/env bash

# 🎮 Terminal Travels Installation Script
# Auto-installs dependencies and sets up Terminal Travels

set -euo pipefail

# Colors for output
readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[0;33m'
readonly BLUE='\033[0;34m'
readonly PURPLE='\033[0;35m'
readonly CYAN='\033[0;36m'
readonly NC='\033[0m' # No Color

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

print_header() {
    echo
    echo -e "${CYAN}░▒▓█▓▒░▒▓█▓▒░▒▓█▓▒░▒▓█▓▒░▒▓█▓▒░▒▓█▓▒░▒▓█▓▒░▒▓█▓▒░${NC}"
    echo
    echo -e "${PURPLE}╔══════════════════════════════════════════════╗${NC}"
    echo -e "${PURPLE}║       🎮  SETTING UP YOUR GAMES  🎲         ║${NC}"
    echo -e "${PURPLE}╚══════════════════════════════════════════════╝${NC}"
    echo
    echo -e "${CYAN}▓█▓▒░▒▓█▓▒░▒▓█▓▒░▒▓█▓▒░▒▓█▓▒░▒▓█▓▒░▒▓█▓▒░▒▓█▓▒░▒${NC}"
    echo
}

detect_os() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
        echo "macos"
    elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
        echo "linux"
    elif [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" ]]; then
        echo "windows"
    else
        echo "unknown"
    fi
}

check_dependency() {
    local cmd="$1"
    local name="$2"

    if command -v "$cmd" &> /dev/null; then
        echo -e "  ✅ ${GREEN}$name${NC} - installed"
        return 0
    else
        echo -e "  ❌ ${RED}$name${NC} - missing"
        return 1
    fi
}

install_macos_dependencies() {
    echo -e "${BLUE}Installing what's missing...${NC}"
    echo

    # Check if brew is installed
    if ! command -v brew &> /dev/null; then
        echo -e "${YELLOW}Need Homebrew first. This'll take a minute...${NC}"
        /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi

    local packages=("gum" "figlet" "lolcat" "frotz" "glulxe" "mpv")

    for package in "${packages[@]}"; do
        echo -e "${CYAN}Getting $package...${NC}"
        brew install "$package" || echo -e "${YELLOW}Couldn't get $package, moving on${NC}"
    done

    # Try to install TADS interpreters (optional)
    brew install qtads 2>/dev/null || brew install frobtads 2>/dev/null || true
}

install_linux_dependencies() {
    echo -e "${BLUE}📦 Installing dependencies via package manager...${NC}"
    echo

    # Detect package manager
    if command -v apt &> /dev/null; then
        echo -e "${CYAN}Using apt (Debian/Ubuntu)...${NC}"
        sudo apt update
        sudo apt install -y gum figlet lolcat frotz glulxe mpv || echo -e "${YELLOW}Warning: Some packages may not be available${NC}"
    elif command -v yum &> /dev/null; then
        echo -e "${CYAN}Using yum (RHEL/CentOS)...${NC}"
        sudo yum install -y figlet || echo -e "${YELLOW}Note: Some packages need manual installation${NC}"
    elif command -v pacman &> /dev/null; then
        echo -e "${CYAN}Using pacman (Arch)...${NC}"
        sudo pacman -S --noconfirm figlet lolcat frotz || echo -e "${YELLOW}Note: Some packages may need AUR${NC}"
    elif command -v dnf &> /dev/null; then
        echo -e "${CYAN}Using dnf (Fedora)...${NC}"
        sudo dnf install -y figlet lolcat frotz || echo -e "${YELLOW}Note: Some packages may not be available${NC}"
    else
        echo -e "${RED}No supported package manager found. Please install manually:${NC}"
        echo "  - gum (https://github.com/charmbracelet/gum)"
        echo "  - figlet"
        echo "  - lolcat"
        echo "  - frotz"
        echo "  - glulxe"
        return 1
    fi
}

check_all_dependencies() {
    echo -e "${BLUE}Checking what you've got...${NC}"
    echo

    local all_good=true

    check_dependency "gum" "Gum" || all_good=false
    check_dependency "figlet" "Figlet" || all_good=false
    check_dependency "lolcat" "Lolcat" || all_good=false
    check_dependency "frotz" "Frotz" || all_good=false
    check_dependency "glulxe" "Glulxe" || all_good=false

    # Optional stuff
    echo
    echo -e "${YELLOW}Nice to have:${NC}"
    check_dependency "qtads" "QTads" || true
    check_dependency "frobtads" "FrobTADS" || true

    echo

    if [[ "$all_good" == true ]]; then
        return 0
    else
        return 1
    fi
}

create_launcher_alias() {
    local shell_rc=""

    # Detect shell and set config file
    if [[ -n "${ZSH_VERSION:-}" ]]; then
        shell_rc="$HOME/.zshrc"
    elif [[ -n "${BASH_VERSION:-}" ]]; then
        shell_rc="$HOME/.bashrc"
        [[ -f "$HOME/.bash_profile" ]] && shell_rc="$HOME/.bash_profile"
    fi

    if [[ -n "$shell_rc" ]]; then
        local alias_line="alias terminal-travels='$SCRIPT_DIR/terminal-travels'"

        # Check if alias already exists
        if ! grep -q "alias terminal-travels=" "$shell_rc" 2>/dev/null; then
            echo -e "${CYAN}Adding 'terminal-travels' command to $shell_rc...${NC}"
            echo >> "$shell_rc"
            echo "# Terminal Travels launcher" >> "$shell_rc"
            echo "$alias_line" >> "$shell_rc"
            echo -e "${GREEN}✅ Added! Restart your terminal or run: source $shell_rc${NC}"
        else
            echo -e "${YELLOW}Alias already exists in $shell_rc${NC}"
        fi
    else
        echo -e "${YELLOW}Couldn't detect shell config. You can run: $SCRIPT_DIR/terminal-travels${NC}"
    fi
}

launch_library() {
    echo -e "${GREEN}🚀 Launching Terminal Travels...${NC}"
    echo
    sleep 1
    "$SCRIPT_DIR/terminal-travels"
}

main() {
    print_header

    local os=$(detect_os)
    echo -e "${CYAN}Detected OS: $os${NC}"
    echo

    # Check if dependencies are already installed
    if check_all_dependencies; then
        echo -e "${GREEN}✅ You're all set!${NC}"
    else
        echo -e "${YELLOW}Missing some stuff. Let me grab it...${NC}"
        echo

        case "$os" in
            "macos")
                install_macos_dependencies
                ;;
            "linux")
                install_linux_dependencies
                ;;
            "windows")
                echo -e "${RED}Windows is not fully supported yet.${NC}"
                echo "Please install dependencies manually or use WSL."
                exit 1
                ;;
            *)
                echo -e "${RED}Unsupported operating system: $os${NC}"
                exit 1
                ;;
        esac

        echo
        echo -e "${BLUE}Rechecking dependencies...${NC}"
        if ! check_all_dependencies; then
            echo -e "${YELLOW}Some dependencies may still be missing. The library may not work fully.${NC}"
            echo "You can still try to run it manually: $SCRIPT_DIR/terminal-travels"
            read -p "Continue anyway? [y/N] " -n 1 -r
            echo
            if [[ ! $REPLY =~ ^[Yy]$ ]]; then
                echo "Installation cancelled."
                exit 1
            fi
        fi
    fi

    echo
    create_launcher_alias

    echo
    echo -e "${GREEN}Done. Everything's ready.${NC}"
    echo
    echo -e "${CYAN}Run 'terminal-travels' to play${NC}"
    echo -e "${CYAN}Or just: $SCRIPT_DIR/terminal-travels${NC}"
    echo

    # Ask if user wants to launch now
    read -p "Launch it now? [Y/n] " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Nn]$ ]]; then
        echo "Cool. Run 'terminal-travels' whenever."
        exit 0
    else
        launch_library
    fi
}

# Handle command line arguments
case "${1:-}" in
    --help|-h)
        echo "🎮 Terminal Travels Installer"
        echo "Usage: $0 [--help]"
        echo
        echo "Automatically installs dependencies and sets up Terminal Travels"
        echo "Supported systems: macOS, Linux"
        echo
        echo "Dependencies installed:"
        echo "  - gum (TUI framework)"
        echo "  - figlet (ASCII art)"
        echo "  - lolcat (rainbow colors)"
        echo "  - frotz (Z-Machine games)"
        echo "  - glulxe (Glulx games)"
        echo "  - qtads/frobtads (TADS games, optional)"
        ;;
    *)
        main
        ;;
esac