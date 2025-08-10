# ⚡ BlockAssist Quick Start

## 🎯 What is BlockAssist?
AI assistant that learns from your Minecraft gameplay. No Minecraft copy needed!

## 🚀 Install & Run (3 Steps)

### 1. Clone & Setup
```bash
git clone https://github.com/gensyn-ai/blockassist.git
cd blockassist
./setup.sh  # Installs Java automatically
```

### 2. Install Python
**macOS:**
```bash
brew install pyenv
pyenv install 3.10 && pyenv global 3.10
pip install psutil readchar
```

**Linux:**
```bash
curl -fsSL https://pyenv.run | bash
# Add to ~/.bashrc: export PATH="$HOME/.pyenv/bin:$PATH" && eval "$(pyenv init -)"
pyenv install 3.10 && pyenv global 3.10
pip install psutil readchar
```

### 3. Run & Play
```bash
python run.py  # or pyenv exec python run.py on macOS
```

## 🎮 First Time Setup
1. **Hugging Face Token:** Get from [huggingface.co](https://huggingface.co) → Settings → Access Tokens (Write permission)
2. **Gensyn Login:** Browser opens to `http://localhost:3000` - create account/login
3. **Play:** Two Minecraft windows open → Press Enter → Build structure → Press Enter to finish

## 🎯 How to Play
- **Left-click** pickaxe to remove blocks
- **Left-click** dirt on red tiles  
- **Right-click** stone/glass/planks on placeholders
- **Goal:** Complete structure as fast as possible!

## 🔧 Quick Fixes
- **Java error:** Re-run `./setup.sh`
- **Python error:** `pyenv global 3.10`
- **Permission error:** `chmod +x setup.sh`
- **Memory error:** Close other apps (need 8GB+ RAM)

## 🏆 Success!
When you see: `Successfully uploaded model to HuggingFace: username/blockassist-xxx`

You've trained the AI! 🚀

---
📖 **Full Guide:** [EASY_INSTALL_GUIDE.md](EASY_INSTALL_GUIDE.md)  
💬 **Help:** [Discord](https://discord.gg/gensyn)  
🐦 **Updates:** [Twitter @bank_of_btc](https://x.com/bank_of_btc)  
📊 **Leaderboard:** [dashboard.gensyn.ai](https://dashboard.gensyn.ai) 