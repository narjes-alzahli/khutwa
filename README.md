# Khatwa (خطوة) - Premium Fitness App

A high-end Arabic-first fitness app for women in Oman. Khatwa—meaning "Step"—is a symbol of empowerment and tranquility, designed to provide a seamless, serene fitness experience.

## 🎯 Features

- **Effortless Walk Tracking**: Track time, distance, and steps with real-time GPS
- **Intuitive Daily Stats**: Beautiful circular progress rings and elegant stat cards
- **Exclusive Walking Circles**: Join private communities for motivation
- **Premium Arabic UI**: Luxurious, minimalist design with RTL support
- **Privacy First**: Control your data with privacy toggles and settings

## 🎨 Design

- **Color Palette**:
  - Desert Sand (#F7E8D0): Soft and warm background
  - Emerald Green (#2B7A78): Primary color for growth and balance
  - Pearl White (#FFFFFF): Clean, luxurious surfaces
  - Rose Gold (#C9A27E): Refined accents

- **Typography**: Cairo font for Arabic, with Noto Sans Arabic fallback
- **RTL Support**: Full right-to-left layout for Arabic speakers
- **Animations**: Smooth, elegant transitions throughout

## 🚀 Getting Started

### Prerequisites

- Flutter 3.x or higher
- Dart 3.x or higher
- iOS: Xcode 14+ (for iOS development)
- Android: Android Studio with Android SDK

### Installation

1. **Check your environment**:
   ```bash
   zsh scripts/check_env.zsh
   ```

2. **Bootstrap tools** (if needed):
   ```bash
   zsh scripts/bootstrap_macos.zsh
   source ~/.zshrc
   ```

3. **Install dependencies**:
   ```bash
   flutter pub get
   ```

4. **Generate localization files**:
   ```bash
   flutter gen-l10n
   ```

5. **Run the app**:
   ```bash
   flutter run
   ```

## 📱 Screens

- **Splash & Onboarding**: Elegant welcome experience with smooth animations
- **Authentication**: Sign up/Login with email, phone, or social accounts (Firebase ready)
- **Home Dashboard**: Circular step progress ring, daily stats, and "Start Walk" button
- **Tracking Screen**: Real-time GPS tracking with privacy toggle
- **Stats Screen**: Weekly/monthly progress charts and achievements
- **Community Screen**: Private walking circles and text-based feed
- **Profile & Settings**: Privacy controls, language switcher, and account management

## 🛠 Tech Stack

- **Flutter 3.x**: Cross-platform framework
- **Riverpod**: State management
- **GoRouter**: Navigation
- **Firebase**: Authentication & Firestore (ready for integration)
- **Google Maps**: GPS tracking (ready for integration)
- **Material 3**: Modern design system
- **flutter_animate**: Smooth animations
- **fl_chart**: Beautiful charts

## 📦 Project Structure

```
lib/
├── core/
│   ├── router/          # Navigation setup
│   ├── theme/           # App theme and colors
│   └── services/        # Mock services for MVP
├── features/
│   ├── auth/            # Authentication screens
│   ├── home/            # Home dashboard
│   ├── tracking/        # GPS tracking
│   ├── stats/           # Statistics and charts
│   ├── community/        # Walking circles
│   └── profile/         # Profile and settings
└── generated/           # Generated localization files
```

## 🔧 Configuration

### Firebase Setup (Optional for MVP)

1. Create a Firebase project
2. Add iOS and Android apps
3. Download configuration files:
   - `google-services.json` → `android/app/`
   - `GoogleService-Info.plist` → `ios/Runner/`
4. Uncomment Firebase initialization in `main.dart`

### Maps Setup (Optional for MVP)

1. Get Google Maps API key
2. Add to `android/app/src/main/AndroidManifest.xml`
3. Add to `ios/Runner/AppDelegate.swift`

## 📝 Localization

The app supports Arabic (default) and English. Localization files are in `lib/l10n/`:
- `app_ar.arb`: Arabic translations
- `app_en.arb`: English translations

Generate localization files with:
```bash
flutter gen-l10n
```

## 🎯 MVP Status

Currently using mock data for:
- Step tracking
- GPS coordinates
- User authentication (ready for Firebase)
- Community feed

## 📄 License

This project is private and proprietary.

## 👥 Contributing

This is a private project. For questions or suggestions, please contact the development team.

---

**Built with ❤️ for women in Oman**
