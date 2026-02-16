#!/bin/bash
set -e

echo "🚀 Setting up Khatwa Flutter project..."

# Check for FVM first (preferred)
if command -v fvm &> /dev/null && [ -f ".fvmrc" ]; then
    echo "✅ FVM detected - using FVM Flutter SDK"
    FLUTTER_CMD="fvm flutter"
    DART_CMD="fvm dart"
    
    # Ensure FVM is set up
    if [ ! -d ".fvm/flutter_sdk" ]; then
        echo "📥 Setting up FVM Flutter SDK..."
        fvm install 3.24.0
        fvm use 3.24.0 --force
    fi
elif command -v flutter &> /dev/null; then
    echo "✅ Using system Flutter installation"
    FLUTTER_CMD="flutter"
    DART_CMD="dart"
else
    echo "❌ Flutter is not installed. Please install Flutter first."
    echo "   Option 1: Run: zsh scripts/setup_fvm.sh (recommended)"
    echo "   Option 2: Run: zsh scripts/bootstrap_macos.zsh"
    exit 1
fi

echo "✅ Flutter found: $($FLUTTER_CMD --version 2>/dev/null | head -n1 || echo 'Checking...')"

# Get dependencies
echo "📦 Installing dependencies..."
$FLUTTER_CMD pub get

# Generate localization files
echo "🌍 Generating localization files..."
$FLUTTER_CMD gen-l10n

# Check for iOS setup
if [ -d "ios" ]; then
    echo "📱 iOS project detected"
    if [ -d "ios/Pods" ]; then
        echo "   Pods already installed"
    else
        echo "   Installing CocoaPods dependencies..."
        cd ios && pod install && cd ..
    fi
fi

# Check for Android setup
if [ -d "android" ]; then
    echo "🤖 Android project detected"
fi

echo ""
echo "✅ Project setup complete!"
echo ""
echo "Next steps:"
echo "1. Run '$FLUTTER_CMD doctor' to check your environment"
echo "2. Run '$FLUTTER_CMD run' to start the app"
echo "3. For iOS: Open ios/Runner.xcworkspace in Xcode"
echo "4. For Android: Open android/ in Android Studio"
echo ""
if [ "$FLUTTER_CMD" = "fvm flutter" ]; then
    echo "💡 Using FVM - remember to use 'fvm flutter' for commands"
fi
