# 🎮 BlockAssist - Easy Installation Guide

**BlockAssist** is an AI assistant that learns from your Minecraft gameplay! It starts with basic knowledge and gets smarter as you play. No Minecraft copy needed - it's included!

## 🚀 Quick Start (Choose Your Platform)

### 📱 macOS Installation (Easiest)

**Prerequisites:**
- macOS 10.14 or later
- Homebrew (install from [brew.sh](https://brew.sh) if you don't have it)

**Step-by-Step:**

1. **Open Terminal** (Press `Cmd + Space`, type "Terminal", press Enter)

2. **Clone the repository:**
   ```bash
   git clone https://github.com/gensyn-ai/blockassist.git
   cd blockassist
   ```

3. **Install Java (Required for Minecraft):**
   ```bash
   ./setup.sh
   ```
   - A Java installer will open automatically
   - Follow the installation prompts
   - Return to Terminal and press Enter when done

4. **Install Python tools:**
   ```bash
   brew install pyenv
   pyenv install 3.10
   pyenv global 3.10
   ```

5. **Install Python packages:**
   ```bash
   pip install psutil readchar
   ```

6. **Run BlockAssist:**
   ```bash
   pyenv exec python run.py
   ```

---

### 🐧 Linux Installation (Ubuntu/Debian)

**Prerequisites:**
- Ubuntu 20.04+ or Debian 11+
- 8GB RAM minimum (16GB recommended)
- 100GB free disk space

**Step-by-Step:**

1. **Open Terminal** (Press `Ctrl + Alt + T`)

2. **Update system:**
   ```bash
   sudo apt update && sudo apt upgrade -y
   ```

3. **Install dependencies:**
   ```bash
   sudo apt install -y make build-essential gcc libssl-dev zlib1g-dev libbz2-dev libreadline-dev libsqlite3-dev libncursesw5-dev xz-utils tk-dev libxml2-dev libxmlsec1-dev libffi-dev liblzma-dev curl git unzip
   ```

4. **Clone the repository:**
   ```bash
   git clone https://github.com/gensyn-ai/blockassist.git
   cd blockassist
   ```

5. **Install Java:**
   ```bash
   ./setup.sh
   ```

6. **Install Python tools:**
   ```bash
   curl -fsSL https://pyenv.run | bash
   echo 'export PYENV_ROOT="$HOME/.pyenv"' >> ~/.bashrc
   echo 'export PATH="$PYENV_ROOT/bin:$PATH"' >> ~/.bashrc
   echo 'eval "$(pyenv init --path)"' >> ~/.bashrc
   echo 'eval "$(pyenv init -)"' >> ~/.bashrc
   source ~/.bashrc
   ```

7. **Install Python 3.10:**
   ```bash
   pyenv install 3.10
   pyenv global 3.10
   ```

8. **Install Python packages:**
   ```bash
   pip install psutil readchar
   ```

9. **Run BlockAssist:**
   ```bash
   python run.py
   ```

---

### 🪟 Windows Installation (WSL2 Recommended)

**Option A: WSL2 (Recommended)**

1. **Install WSL2:**
   - Open PowerShell as Administrator
   - Run: `wsl --install`
   - Restart your computer
   - Follow the Ubuntu setup prompts

2. **Follow the Linux instructions above** (Ubuntu/Debian section)

**Option B: Virtual Machine**
- Download [VirtualBox](https://www.virtualbox.org/)
- Install Ubuntu Desktop
- Follow the Linux instructions above

---

## 🎯 First Time Setup

When you run BlockAssist for the first time:

1. **Hugging Face Token:**
   - Go to [huggingface.co](https://huggingface.co)
   - Create an account
   - Go to Settings → Access Tokens
   - Create a new token with **Write** permissions
   - Copy and paste the token when prompted

2. **Gensyn Login:**
   - A browser window will open to `http://localhost:3000`
   - Create a Gensyn account or log in
   - Return to the terminal

3. **Play Minecraft:**
   - Two Minecraft windows will open
   - Press `Enter` in the terminal
   - Click on the first Minecraft window
   - Press `Enter` in the game window to enable controls
   - Build the structure shown in the game
   - Return to terminal and press `Enter` to finish

## 🎮 How to Play

1. **Objective:** Complete the building structure as quickly as possible
2. **Controls:**
   - **Left-click** with pickaxe to remove blocks
   - **Left-click** with dirt to place on red tiles
   - **Right-click** with stone/glass/planks to place on placeholders
3. **Goal:** The faster you complete it, the better the AI training!

## 🔧 Troubleshooting

### Common Issues:

**"Java not found"**
- Re-run `./setup.sh` and make sure Java installation completes

**"Python version error"**
- Make sure you're using Python 3.10: `python --version`
- If not, run: `pyenv global 3.10`

**"Permission denied"**
- Make setup script executable: `chmod +x setup.sh`

**"Minecraft won't start"**
- Check you have at least 8GB RAM available
- Close other applications to free up memory

**"Hugging Face token error"**
- Make sure your token has **Write** permissions
- Generate a new token if needed

### Getting Help:

- Check the logs: `tail -f logs/run.log`
- Join the [Discord community](https://discord.gg/gensyn)
- Follow us on [Twitter @bank_of_btc](https://x.com/bank_of_btc) for updates
- Report issues on [GitHub](https://github.com/gensyn-ai/blockassist/issues)

## 🏆 Leaderboard & Rewards

- Track your progress on the [BlockAssist leaderboard](https://dashboard.gensyn.ai)
- Share your gameplay videos on Discord and [Twitter @bank_of_btc](https://x.com/bank_of_btc)
- Earn participation points for each completed episode

## 📝 Configuration

You can customize settings in `src/blockassist/config.yaml`:
- `episode_count`: Number of episodes to play
- `num_training_iters`: Training iterations

## 🎉 You're Ready!

Once you see a successful upload message like:
```
Successfully uploaded model to HuggingFace: username/blockassist-xxx
```

You've successfully contributed to training the AI! 🚀

---

**Need help?** Join our [Discord](https://discord.gg/gensyn), follow us on [Twitter @bank_of_btc](https://x.com/bank_of_btc), or check the [main README](README.md) for more details. 