#!/bin/bash

# BlockAssist Easy Installer
# This script automates the installation process for BlockAssist

set -e

echo "🎮 BlockAssist Easy Installer"
echo "=============================="

# Detect OS
if [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macos"
    echo "📱 Detected macOS"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    OS="linux"
    echo "🐧 Detected Linux"
else
    echo "❌ Unsupported OS: $OSTYPE"
    echo "Please use macOS or Linux (Ubuntu/Debian recommended)"
    exit 1
fi

# Check if we're in the blockassist directory
if [ ! -f "setup.sh" ]; then
    echo "❌ Please run this script from the blockassist directory"
    echo "Run: cd blockassist"
    exit 1
fi

echo ""
echo "🔧 Step 1: Installing Java..."
if [ ! -f "setup.sh" ]; then
    echo "❌ setup.sh not found. Please run this from the blockassist directory"
    exit 1
fi

chmod +x setup.sh
./setup.sh

echo ""
echo "🐍 Step 2: Installing Python 3.10..."

if [ "$OS" = "macos" ]; then
    # macOS installation
    if ! command -v brew &> /dev/null; then
        echo "❌ Homebrew not found. Please install it first:"
        echo "   /bin/bash -c \"\$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)\""
        exit 1
    fi
    
    echo "📦 Installing pyenv via Homebrew..."
    brew install pyenv
    
    # Add pyenv to shell
    if ! grep -q "pyenv init" ~/.zshrc; then
        echo 'export PYENV_ROOT="$HOME/.pyenv"' >> ~/.zshrc
        echo 'export PATH="$PYENV_ROOT/bin:$PATH"' >> ~/.zshrc
        echo 'eval "$(pyenv init --path)"' >> ~/.zshrc
        echo 'eval "$(pyenv init -)"' >> ~/.zshrc
    fi
    
    # Source the updated profile
    export PYENV_ROOT="$HOME/.pyenv"
    export PATH="$PYENV_ROOT/bin:$PATH"
    eval "$(pyenv init --path)"
    eval "$(pyenv init -)"
    
else
    # Linux installation
    echo "📦 Installing pyenv..."
    curl -fsSL https://pyenv.run | bash
    
    # Add pyenv to shell
    if ! grep -q "pyenv init" ~/.bashrc; then
        echo 'export PYENV_ROOT="$HOME/.pyenv"' >> ~/.bashrc
        echo 'export PATH="$PYENV_ROOT/bin:$PATH"' >> ~/.bashrc
        echo 'eval "$(pyenv init --path)"' >> ~/.bashrc
        echo 'eval "$(pyenv init -)"' >> ~/.bashrc
    fi
    
    # Source the updated profile
    export PYENV_ROOT="$HOME/.pyenv"
    export PATH="$PYENV_ROOT/bin:$PATH"
    eval "$(pyenv init --path)"
    eval "$(pyenv init -)"
fi

echo "🐍 Installing Python 3.10..."
pyenv install 3.10 -s
pyenv global 3.10

echo ""
echo "📦 Step 3: Installing Python packages..."
pip install --upgrade pip
pip install psutil readchar

echo ""
echo "✅ Installation complete!"
echo ""
echo "🚀 To run BlockAssist:"
if [ "$OS" = "macos" ]; then
    echo "   pyenv exec python run.py"
else
    echo "   python run.py"
fi
echo ""
echo "📖 For detailed instructions, see: EASY_INSTALL_GUIDE.md"
echo "⚡ For quick reference, see: QUICK_START.md"
echo "🐦 Follow us on Twitter: @bank_of_btc"
echo ""
echo "🎮 Happy gaming!" 