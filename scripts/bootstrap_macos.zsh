#!/bin/zsh
set -euo pipefail

echo "Bootstrap macOS dev tools for Khatwa (non-destructive where possible)"

has() { command -v "$1" >/dev/null 2>&1; }

if ! has brew; then
  echo "Installing Homebrew..."
  /bin/zsh -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

echo "Ensuring Flutter and CocoaPods..."
if ! has flutter; then
  brew install --cask flutter
fi

if ! has pod; then
  sudo gem install cocoapods
fi

echo "Xcode setup..."
if [ -d "/Applications/Xcode.app" ]; then
  sudo xcodebuild -license accept || true
  sudo xcode-select -s /Applications/Xcode.app/Contents/Developer
else
  echo "[Notice] Install Xcode from the App Store, then re-run."
fi

echo "Android SDK tools..."
if [ ! -d "$HOME/Library/Android/sdk" ]; then
  echo "[Notice] Install Android Studio and SDK components manually."
fi

echo "CLI PATH hints..."
grep -q "/Applications/Flutter/bin" ~/.zshrc 2>/dev/null || echo 'export PATH="$PATH:/Applications/Flutter/bin"' >> ~/.zshrc
grep -q "ANDROID_SDK_ROOT" ~/.zshrc 2>/dev/null || echo 'export ANDROID_SDK_ROOT="$HOME/Library/Android/sdk"' >> ~/.zshrc
grep -q "platform-tools" ~/.zshrc 2>/dev/null || echo 'export PATH="$PATH:$ANDROID_SDK_ROOT/platform-tools:$ANDROID_SDK_ROOT/emulator"' >> ~/.zshrc

echo "Node + Firebase CLI..."
if ! has node; then
  brew install node
fi
if ! has firebase; then
  npm i -g firebase-tools
fi

echo "All set. Open a new terminal or 'source ~/.zshrc' to refresh PATH."



