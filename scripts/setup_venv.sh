#!/bin/bash
set -e

echo "🐍 Setting up Python virtual environment (if needed)..."

# Check if there are any Python requirements
if [ -f "requirements.txt" ]; then
    echo "📋 Found requirements.txt"
    
    # Check if Python 3 is available
    if ! command -v python3 &> /dev/null; then
        echo "❌ Python 3 is not installed"
        exit 1
    fi
    
    # Create virtual environment
    if [ ! -d "venv" ]; then
        echo "📦 Creating virtual environment..."
        python3 -m venv venv
        echo "✅ Virtual environment created"
    else
        echo "✅ Virtual environment already exists"
    fi
    
    # Activate and install requirements
    echo "📥 Installing Python dependencies..."
    source venv/bin/activate
    pip install --upgrade pip
    pip install -r requirements.txt
    
    echo ""
    echo "✅ Python virtual environment setup complete!"
    echo ""
    echo "💡 To activate: source venv/bin/activate"
else
    echo "ℹ️  No requirements.txt found - this is a Flutter/Dart project"
    echo "   Flutter dependencies are managed via pubspec.yaml"
    echo "   Use 'fvm flutter pub get' to install Dart packages"
fi
