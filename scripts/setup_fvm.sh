#!/bin/bash
set -e

echo "🔧 Setting up FVM (Flutter Version Manager)..."

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "❌ Homebrew is not installed. Installing..."
    /bin/zsh -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# Install FVM if not installed
if ! command -v fvm &> /dev/null; then
    echo "📦 Installing FVM..."
    brew tap leoafarias/fvm
    brew install fvm
    echo "✅ FVM installed"
else
    echo "✅ FVM already installed: $(fvm --version)"
fi

# Install Flutter SDK via FVM
echo "📥 Installing Flutter SDK 3.24.0 via FVM..."
fvm install 3.24.0

# Use the Flutter version for this project
echo "🔗 Linking Flutter SDK to project..."
fvm use 3.24.0 --force

# Verify installation
echo ""
echo "✅ FVM setup complete!"
echo ""
echo "Flutter version:"
fvm flutter --version | head -n1
echo ""
echo "💡 Usage:"
echo "   Use 'fvm flutter' instead of 'flutter' for commands"
echo "   Example: fvm flutter pub get"
echo "   Example: fvm flutter run"
