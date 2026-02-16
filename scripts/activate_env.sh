#!/bin/bash

# Activate Flutter environment (FVM)
if [ -f ".fvm/flutter_sdk" ] || [ -d ".fvm" ]; then
    echo "🔗 Using FVM Flutter SDK..."
    export PATH="$PWD/.fvm/flutter_sdk/bin:$PATH"
    alias flutter="fvm flutter"
    alias dart="fvm dart"
    echo "✅ FVM environment activated"
    echo "   Use 'fvm flutter' or 'flutter' (aliased) for commands"
elif command -v fvm &> /dev/null; then
    echo "💡 FVM is installed. Run 'fvm use 3.24.0' to set up Flutter SDK"
fi

# Activate Python virtual environment (if exists)
if [ -d "venv" ]; then
    echo "🐍 Activating Python virtual environment..."
    source venv/bin/activate
    echo "✅ Python venv activated"
fi

echo ""
echo "Environment ready! 🚀"
