#!/bin/bash

# 🦞 OpenClaw Skills Installer
# Installs curated skills from awesome-openclaw-skills collection

set -e

SKILLS_DIR="${HOME}/.openclaw/skills"
CATEGORY="${1:-all}"

echo "🦞 OpenClaw Skills Installer"
echo "============================"
echo ""

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Define skill categories
declare -A SKILL_CATEGORIES

SKILL_CATEGORIES[mac]=\"apple-calendar apple-contacts apple-docs apple-mail-search apple-media apple-music apple-notes apple-photos apple-reminders appletv calctl mac-node-snapshot mac-tts mac-use macbook-optimizer mission-control notectl peekaboo screen-vision shortcuts clawtunes\"

SKILL_CATEGORIES[browser]=\"browser agentic-browser playwright-browser-automation playwright-scraper-skill web-scraper firecrawl firecrawl-cli browsh atl-browser\"

SKILL_CATEGORIES[tts]=\"mac-tts mlx-tts openai-tts kokoro-tts edge-tts-uvx voice-wake-say homepod-tts minimax-tts elevenlabs-stt\"

SKILL_CATEGORIES[screen]=\"screen-vision peekaboo screenshot-capture snap screen-recorder camsnap deepread-ocr terminal-screenshots image\"

SKILL_CATEGORIES[dev]=\"github git-essentials gitclassic docker k8s react py vscode cursor-agent database postgres aws-infra s3\"

SKILL_CATEGORIES[meta]=\"self-evolving-skill skill-guard agent-autonomy-kit auto-updater skill-scanner-guard openclaw-anything\"

SKILL_CATEGORIES[productivity]=\"apple-notes apple-reminders apple-calendar things-mac notectl calctl obsidian notion\"

SKILL_CATEGORIES[ai]=\"brainstorming writing-plans writing-skills verification-before-completion computer-use desktop-control\"

install_skill() {
    local skill=$1
    echo -e "${YELLOW}Installing: $skill${NC}"
    if npx clawhub@latest install "$skill" --no-input 2>/dev/null; then
        echo -e "${GREEN}✓ Installed: $skill${NC}"
    else
        echo "⚠ Failed to install: $skill (may already exist or not found)"
    fi
}

install_category() {
    local category=$1
    local skills=$2
    
    echo ""
    echo "📦 Installing $category skills..."
    echo "--------------------------------"
    
    for skill in $skills; do
        install_skill "$skill"
    done
}

# Main installation logic
case "$CATEGORY" in
    mac)
        install_category "macOS System" "${SKILL_CATEGORIES[mac]}"
        ;;
    browser)
        install_category "Browser" "${SKILL_CATEGORIES[browser]}"
        ;;
    tts)
        install_category "TTS" "${SKILL_CATEGORIES[tts]}"
        ;;
    screen)
        install_category "Screen/OCR" "${SKILL_CATEGORIES[screen]}"
        ;;
    dev)
        install_category "Development" "${SKILL_CATEGORIES[dev]}"
        ;;
    meta)
        install_category "Meta/Self-Evolving" "${SKILL_CATEGORIES[meta]}"
        ;;
    productivity)
        install_category "Productivity" "${SKILL_CATEGORIES[productivity]}"
        ;;
    ai)
        install_category "AI Tools" "${SKILL_CATEGORIES[ai]}"
        ;;
    all|*)
        echo "Installing ALL skills (this may take a while)..."
        for category in mac browser tts screen dev meta productivity ai; do
            install_category "$category" "${SKILL_CATEGORIES[$category]}"
        done
        ;;
esac

echo ""
echo "============================"
echo "✅ Installation complete!"
echo ""
echo "Check installed skills:"
echo "  openclaw skills list"
echo ""
echo "Or:"
echo "  npx clawhub@latest list"
