#!/bin/bash

# MCP Wikipedia Server Setup Script
# This script sets up the MCP Wikipedia Server environment

set -e  # Exit on any error

echo "🚀 MCP Wikipedia Server Setup"
echo "=============================="

# Check if Python 3.11 is available
echo "📋 Checking Python version..."
if ! command -v python3.11 &> /dev/null; then
    echo "❌ Python 3.11 not found. Please install Python 3.11 first."
    echo "   You can use: brew install python@3.11"
    echo "   Or use pyenv: pyenv install 3.11.10"
    exit 1
fi

# Check Python version
PYTHON_VERSION=$(python3.11 --version 2>&1 | cut -d' ' -f2)
echo "✅ Found Python $PYTHON_VERSION"

# Create virtual environment if it doesn't exist
if [ ! -d ".venv311" ]; then
    echo "🔧 Creating virtual environment..."
    python3.11 -m venv .venv311
    echo "✅ Virtual environment created"
else
    echo "✅ Virtual environment already exists"
fi

# Activate virtual environment
echo "🔌 Activating virtual environment..."
source .venv311/bin/activate

# Upgrade pip
echo "⬆️  Upgrading pip..."
pip install --upgrade pip --quiet

# Install required packages
echo "📦 Installing required packages..."
pip install wikipedia mcp fastmcp --quiet

# Verify installations
echo "🔍 Verifying installations..."

# Test Wikipedia
if python -c "import wikipedia; print('Wikipedia:', wikipedia.__version__)" 2>/dev/null; then
    echo "✅ Wikipedia package working"
else
    echo "❌ Wikipedia package failed"
    exit 1
fi

# Test MCP
if python -c "import mcp; print('MCP package working')" 2>/dev/null; then
    echo "✅ MCP package working"
else
    echo "❌ MCP package failed"
    exit 1
fi

# Test FastMCP
if python -c "from mcp.server.fastmcp import FastMCP; print('FastMCP working')" 2>/dev/null; then
    echo "✅ FastMCP working"
else
    echo "❌ FastMCP failed"
    exit 1
fi

echo ""
echo "🎉 Setup completed successfully!"
echo ""
echo "📖 Next steps:"
echo "   1. Activate environment: source .venv311/bin/activate"
echo "   2. Start server: cd src/mcp_server && python mcp_server.py"
echo "   3. Read the guide: cat GUIDE.md"
echo ""
echo "🔗 Quick reference: cat QUICK_REF.md"
