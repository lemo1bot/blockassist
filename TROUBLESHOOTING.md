# 🔧 BlockAssist Troubleshooting Guide

## 🚨 Common Issues & Solutions

### Java Issues

**Error: "Java not found" or "java: command not found"**
```bash
# Re-run the setup script
./setup.sh

# On macOS, make sure Java installer completed
# On Linux, check if Java is in PATH
echo $JAVA_HOME
java -version
```

**Error: "Permission denied" on setup.sh**
```bash
chmod +x setup.sh
./setup.sh
```

### Python Issues

**Error: "Python version error" or "Python 3.10 required"**
```bash
# Check current Python version
python --version

# Set Python 3.10 as global
pyenv global 3.10

# Verify the change
python --version
```

**Error: "pyenv: command not found"**
```bash
# macOS
brew install pyenv

# Linux
curl -fsSL https://pyenv.run | bash
# Then add to ~/.bashrc:
# export PYENV_ROOT="$HOME/.pyenv"
# export PATH="$PYENV_ROOT/bin:$PATH"
# eval "$(pyenv init --path)"
# eval "$(pyenv init -)"
```

**Error: "pip: command not found"**
```bash
# Install pip
python -m ensurepip --upgrade

# Or use pyenv
pyenv exec pip install psutil readchar
```

### Minecraft Issues

**Error: "Minecraft won't start" or "Out of memory"**
- Close other applications to free up RAM
- Ensure you have at least 8GB RAM available
- On macOS: Check Activity Monitor for memory usage
- On Linux: Check with `free -h`

**Error: "Minecraft window not responding"**
- Wait 30-60 seconds for Minecraft to fully load
- Click on the Minecraft window to focus it
- Press Enter in the game window to enable controls

**Error: "Two Minecraft windows didn't open"**
- Check logs: `tail -f logs/run.log`
- Restart the application: `python run.py`
- Ensure Java is properly installed

### Hugging Face Issues

**Error: "Invalid Hugging Face token"**
1. Go to [huggingface.co](https://huggingface.co)
2. Sign in to your account
3. Go to Settings → Access Tokens
4. Create a new token with **Write** permissions
5. Copy the token and paste it when prompted

**Error: "Token doesn't have write permissions"**
- Make sure your token has **Write** access (not just Read)
- Generate a new token with proper permissions

### Gensyn Login Issues

**Error: "Browser didn't open for login"**
- Manually open: `http://localhost:3000`
- Create a Gensyn account if you don't have one
- Complete the login process

**Error: "Login failed"**
- Check if the local server is running
- Try refreshing the browser page
- Check logs: `tail -f logs/yarn.log`

### Network Issues

**Error: "Connection timeout" or "Network error"**
- Check your internet connection
- Try using a different network
- If behind a firewall, ensure ports 3000 and 25565 are open

## 🔍 Debug Commands

### Check System Requirements
```bash
# Check RAM
free -h  # Linux
top -l 1 | grep PhysMem  # macOS

# Check disk space
df -h

# Check Java
java -version

# Check Python
python --version
pyenv versions
```

### View Logs
```bash
# Main application logs
tail -f logs/run.log

# Minecraft logs
tail -f logs/malmo.log

# Web server logs
tail -f logs/yarn.log

# All recent logs
tail -n 50 logs/*.log
```

### Reset Installation
```bash
# Remove Python environment (if using virtual environment)
rm -rf blockassist-venv/

# Reinstall dependencies
pip install -e . --no-cache-dir
pip install "mbag-gensyn[malmo]" --no-cache-dir
```

## 🆘 Still Having Issues?

### Get Help
1. **Check logs first:** `tail -f logs/run.log`
2. **Join Discord:** [gensyn.ai/discord](https://discord.gg/gensyn)
3. **Follow Twitter:** [@bank_of_btc](https://x.com/bank_of_btc) for updates
4. **Report on GitHub:** [github.com/gensyn-ai/blockassist/issues](https://github.com/gensyn-ai/blockassist/issues)

### When Reporting Issues
Include:
- Your operating system and version
- Python version: `python --version`
- Java version: `java -version`
- Error messages from logs
- Steps you followed

### Alternative Installation Methods

**Docker (Advanced)**
```bash
# If you have Docker installed
docker build -t blockassist .
docker run -it blockassist
```

**Cloud GPU (VNC)**
- Use Vast.ai with Linux Desktop template
- Follow the cloud setup guide in the main README

## ✅ Success Checklist

Before running BlockAssist, ensure:
- [ ] Java 8 is installed and working
- [ ] Python 3.10 is active (`python --version`)
- [ ] Required packages are installed (`pip list | grep -E "(psutil|readchar)"`)
- [ ] You have 8GB+ RAM available
- [ ] You have a Hugging Face account with Write token
- [ ] You have a Gensyn account

## 🎯 Quick Fix Commands

```bash
# Complete reset and reinstall
rm -rf blockassist-venv/
./setup.sh
pyenv global 3.10
pip install psutil readchar
python run.py
```

---

**Need more help?** Check the [EASY_INSTALL_GUIDE.md](EASY_INSTALL_GUIDE.md), join our [Discord](https://discord.gg/gensyn), or follow us on [Twitter @bank_of_btc](https://x.com/bank_of_btc)! 