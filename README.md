# 🦞 Awesome OpenClaw Skills

 curated collection of 90+ OpenClaw skills for macOS automation, AI agents, and productivity.

## 📊 Stats

- **Total Skills**: 90
- **Ready Skills**: 87
- **Categories**: 12

## 🚀 Quick Install

```bash
# Clone this repository
git clone https://github.com/jiangopen8/awesome-openclaw-skills.git
cd awesome-openclaw-skills

# Install all skills
bash install.sh

# Or install specific category
bash install.sh mac        # macOS skills
bash install.sh browser    # Browser skills
bash install.sh tts        # TTS skills
```

## 📁 Categories

### 🍎 macOS System (24 skills)
- apple-notes - Manage Apple Notes
- apple-reminders - Manage reminders
- apple-calendar - Calendar management
- apple-contacts - Contacts lookup
- apple-mail-search - Mail search
- apple-photos - Photos management
- apple-music - Music control
- appletv - Apple TV control
- mac-use - macOS GUI automation
- peekaboo - UI automation with element IDs
- screen-vision - Local OCR
- shortcuts - Generate Shortcuts
- ... and more

### 🌐 Browser & Web (11 skills)
- browser - Web automation
- agentic-browser - AI browser agent
- playwright-browser-automation - Playwright control
- web-scraper - Data extraction
- firecrawl - Web scraping
- browsh - Text browser

### 🎙️ TTS & Voice (9 skills)
- mac-tts - Native macOS TTS
- mlx-tts - Apple Silicon TTS
- openai-tts - OpenAI TTS
- kokoro-tts - Local Kokoro TTS
- edge-tts-uvx - Microsoft Edge TTS
- voice-wake-say - Voice responses

### 📸 Screen & OCR (10 skills)
- screen-vision - Vision Framework OCR
- peekaboo - Screenshot automation
- screenshot-capture - Screenshot processing
- deepread-ocr - AI OCR platform
- screen-recorder - Screen recording

### 🧠 Meta & Self-Evolving (6 skills)
- self-evolving-skill - Auto skill generation
- skill-guard - Security scanner
- agent-autonomy-kit - Proactive agent
- auto-updater - Daily auto-updates
- openclaw-anything - OpenClaw management

### 🛠️ Development (20+ skills)
- github - GitHub CLI
- docker - Container management
- k8s - Kubernetes
- react - React development
- py - Python development
- vscode - VSCode integration
- cursor-agent - Cursor IDE
- ... and more

## 📋 Full Skill List

See [skills-list.txt](skills-list.txt) for complete list.

## ⚙️ Configuration

### Required API Keys

```bash
# Optional: For web search
export BRAVE_API_KEY="your-key"

# Optional: For OpenAI TTS
export OPENAI_API_KEY="sk-..."

# Optional: For Firecrawl
export FIRECRAWL_API_KEY="fc-..."

# Optional: For DeepRead OCR
export DEEPREAD_API_KEY="sk-..."
```

## 🔧 Manual Installation

```bash
# Install individual skill
npx clawhub@latest install <skill-name>

# Example
npx clawhub@latest install mac-tts
npx clawhub@latest install peekaboo
```

## 🛡️ Security

All skills are scanned with skill-guard before installation:
- Prompt injection detection
- Malware pattern scanning
- Hardcoded secret detection
- Data exfiltration URL detection

## 📜 License

This is a curated list. Individual skills have their own licenses.

## 🤝 Contributing

1. Install new skills
2. Test them
3. Add to skills-list.txt
4. Submit PR

## 🙏 Credits

- [OpenClaw](https://openclaw.ai) - The AI agent platform
- [ClawHub](https://clawhub.ai) - Skills registry
- All skill authors

---

**Note**: Skills are installed from ClawHub. This repository provides installation convenience, not the actual skill code.
