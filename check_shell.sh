#!/usr/bin/env bash
set -e

echo "🔍 Checking common shell config files..."
echo "-------------------------------------------"

check_file() {
    local file=$1
    local desc=$2
    if [ -f "$file" ]; then
        printf "✅ %-20s %s\n" "$(basename "$file")" "$desc"
    else
        printf "❌ %-20s %s\n" "$(basename "$file")" "$desc"
    fi
}

# bash 相关
echo "🐚 Bash:"
check_file "$HOME/.bashrc" "→ Interactive shell (Linux)"
check_file "$HOME/.bash_profile" "→ Login shell (macOS)"

# zsh 相关
echo
echo "💫 Zsh:"
check_file "$HOME/.zshrc" "→ Main config, always loaded"
check_file "$HOME/.zprofile" "→ Login shell only"

# fish 相关
echo
echo "🐠 Fish:"
check_file "$HOME/.config/fish/config.fish" "→ Main fish config"

# nushell 相关
echo
echo "🪶 Nushell:"
check_file "$HOME/.config/nushell/config.nu" "→ Main nushell config"
check_file "$HOME/.config/nushell/env.nu" "→ Environment setup"

echo
echo "-------------------------------------------"
echo "✅ Check complete!"
