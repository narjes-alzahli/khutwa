# Environment Setup Guide

## Flutter Environment (FVM - Flutter Version Manager)

This project uses **FVM** (Flutter Version Manager) to manage the Flutter SDK version, similar to how Python uses virtual environments.

### Quick Setup

```bash
# Install and set up FVM
zsh scripts/setup_fvm.sh

# This will:
# 1. Install FVM via Homebrew
# 2. Install Flutter SDK 3.24.0
# 3. Link it to this project
```

### Using FVM

After setup, use `fvm flutter` instead of `flutter`:

```bash
# Install dependencies
fvm flutter pub get

# Run the app
fvm flutter run

# Generate localization
fvm flutter gen-l10n

# Build for release
fvm flutter build ios
fvm flutter build apk
```

### Activate Environment

You can activate the environment in your shell:

```bash
source scripts/activate_env.sh
```

This will:
- Set up FVM Flutter SDK in PATH
- Create aliases for `flutter` and `dart` commands
- Activate Python venv if it exists

### Manual FVM Setup

If you prefer to set it up manually:

```bash
# Install FVM
brew tap leoafarias/fvm
brew install fvm

# Install Flutter SDK
fvm install 3.24.0

# Use for this project
fvm use 3.24.0 --force
```

### Flutter SDK Version

The project is configured to use **Flutter 3.24.0** (stable channel).

Configuration files:
- `.fvmrc` - FVM configuration
- `fvm_config.json` - Alternative config format
- `.fvm/fvm_config.json` - FVM internal config

## Python Environment (Optional)

If you have Python scripts or tools, you can set up a virtual environment:

```bash
# Set up Python venv
zsh scripts/setup_venv.sh

# Activate manually
source venv/bin/activate
```

## Dart Dependencies

Flutter/Dart dependencies are managed via `pubspec.yaml`:

```bash
# Install Dart packages
fvm flutter pub get

# Update packages
fvm flutter pub upgrade

# Check for outdated packages
fvm flutter pub outdated
```

## Environment Variables

You may want to add these to your `~/.zshrc`:

```bash
# FVM
export PATH="$HOME/fvm/default/bin:$PATH"

# Or for project-specific
export PATH="$PWD/.fvm/flutter_sdk/bin:$PATH"
```

## IDE Setup

### VS Code

Install the **FVM** extension and it will automatically use the project's Flutter SDK.

### Android Studio / IntelliJ

1. Go to Settings → Languages & Frameworks → Flutter
2. Set Flutter SDK path to: `$PROJECT_ROOT/.fvm/flutter_sdk`

## Troubleshooting

**FVM not found:**
```bash
brew tap leoafarias/fvm
brew install fvm
```

**Flutter SDK not found:**
```bash
fvm install 3.24.0
fvm use 3.24.0 --force
```

**Permission issues:**
```bash
chmod +x scripts/*.sh
```

## Benefits of FVM

✅ **Version Isolation**: Each project can use a different Flutter version  
✅ **Team Consistency**: Everyone uses the same Flutter version  
✅ **Easy Updates**: Switch versions without affecting other projects  
✅ **CI/CD Friendly**: Ensures consistent builds  

---

**Note**: If you don't want to use FVM, you can use the system Flutter installation directly. Just make sure it's Flutter 3.24.0 or compatible.
