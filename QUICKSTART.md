# Quick Start Guide

## 🚀 Getting Started in 5 Minutes

### Step 1: Install Flutter (if not already installed)

```bash
# Check what you have
zsh scripts/check_env.zsh

# Install missing tools
zsh scripts/bootstrap_macos.zsh
source ~/.zshrc
```

### Step 2: Verify Flutter Installation

```bash
flutter doctor
```

Fix any issues shown by `flutter doctor`.

### Step 3: Set Up the Project

```bash
# Install dependencies and generate files
zsh scripts/setup_project.sh
```

Or manually:
```bash
flutter pub get
flutter gen-l10n
```

### Step 4: Run the App

```bash
# List available devices
flutter devices

# Run on iOS Simulator
flutter run -d ios

# Run on Android Emulator
flutter run -d android
```

## 📱 First Run

1. The app will start with a **Splash Screen** (3 seconds)
2. Then show **Onboarding** screens
3. You can **Skip** or go through onboarding
4. **Sign Up** or **Login** (currently mock - will work with Firebase)
5. Explore the **Home Dashboard** with step tracking
6. Try the **Tracking** screen to start a walk
7. Check **Stats** for progress charts
8. Visit **Community** for walking circles
9. Manage **Profile & Settings**

## 🎨 Current Features

✅ All screens implemented  
✅ Arabic/English localization  
✅ Premium theme with custom colors  
✅ Smooth animations  
✅ Mock data for testing  
⏳ Firebase integration (ready to connect)  
⏳ Real GPS tracking (ready to connect)  
⏳ Actual step counting (ready to connect)  

## 🔧 Next Steps

1. **Add Firebase**:
   - Create Firebase project
   - Add `google-services.json` and `GoogleService-Info.plist`
   - Uncomment Firebase init in `main.dart`

2. **Add Google Maps**:
   - Get API key
   - Add to Android/iOS configs
   - Replace map placeholder in tracking screen

3. **Add Cairo Font**:
   - Download from Google Fonts
   - Place in `assets/fonts/`
   - Update `pubspec.yaml` if needed

4. **Customize Logo**:
   - Add app icon to `assets/icons/`
   - Update splash screen logo

## 🐛 Troubleshooting

**Flutter not found:**
```bash
export PATH="$PATH:/Applications/Flutter/bin"
# Or add to ~/.zshrc
```

**iOS build issues:**
```bash
cd ios
pod install
cd ..
```

**Android build issues:**
- Open Android Studio
- Let it sync Gradle
- Check SDK is installed

**Localization not working:**
```bash
flutter gen-l10n
flutter clean
flutter pub get
```

## 📚 Resources

- [Flutter Docs](https://flutter.dev/docs)
- [Riverpod Docs](https://riverpod.dev)
- [GoRouter Docs](https://gorouter.dev)
- [Firebase Flutter](https://firebase.flutter.dev)

---

**Need help?** Check the main README.md for detailed information.
