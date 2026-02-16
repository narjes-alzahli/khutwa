# Firebase setup for Khatwa

Follow these steps to connect your Flutter app to Firebase (Auth + Firestore).

---

## 1. Create a Firebase project

1. Go to [Firebase Console](https://console.firebase.google.com/).
2. Click **Add project** (or **Create a project**).
3. Enter a name (e.g. **Khatwa**), accept terms, continue.
4. Turn **Google Analytics** on or off (optional), then create the project.

---

## 2. Add your apps to the project

### iOS app

1. In the project overview, click the **iOS** icon to add an iOS app.
2. **iOS bundle ID**: use the same as in Xcode. For this project it is:
   - Open `ios/Runner.xcodeproj` (or the workspace) in Xcode.
   - Select the **Runner** target → **General** → **Bundle Identifier** (e.g. `com.example.khutwa` or your domain).
3. Enter an **App nickname** (e.g. Khatwa iOS) and optionally **App Store ID**. Click **Register app**.
4. **Download `GoogleService-Info.plist`** and click **Next** (you can skip the remaining steps in the wizard).
5. Place the file in your Flutter project:
   ```text
   khutwa/
   └── ios/
       └── Runner/
           └── GoogleService-Info.plist   ← put it here
   ```
6. In Xcode: **Runner** target → **Build Phases** → ensure `GoogleService-Info.plist` is listed under **Copy Bundle Resources**. If you added it in the `Runner` folder in Finder, it’s usually picked up automatically.

### Android app

1. In the same Firebase project, click **Add app** → **Android**.
2. **Android package name**: use the one from your app. For this project:
   - Check `android/app/build.gradle` for `applicationId` (e.g. `com.example.khutwa`).
3. Enter an **App nickname** (e.g. Khatwa Android). Click **Register app**.
4. **Download `google-services.json`** and click **Next**.
5. Place the file in your Flutter project:
   ```text
   khutwa/
   └── android/
       └── app/
           └── google-services.json   ← put it here
   ```
6. The Android app already uses the Firebase plugins; the Gradle plugin will pick up `google-services.json` automatically.

---

## 3. Enable Auth and Firestore

1. In Firebase Console, go to **Build** → **Authentication** → **Get started** → enable **Email/Password** (and any other methods you need).
2. Go to **Build** → **Firestore Database** → **Create database** → choose **Start in test mode** (or production with rules). Pick a region and enable.

---

## 4. Enable Firebase in your Flutter app

1. Add the Firebase init call and the import in `lib/main.dart`:

```dart
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([...]);

  await Firebase.initializeApp();   // ← uncomment and add import

  runApp(const ProviderScope(child: KhatwaApp()));
}
```

2. Run the app:
   ```bash
   flutter pub get
   flutter run -d "iPhone 16e"   # or your device
   ```

---

## 5. Optional: FlutterFire CLI (alternative)

You can also use the FlutterFire CLI to create the Firebase project and download config files:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

This will create/select the Firebase project and add `GoogleService-Info.plist` and `google-services.json` to the correct places. You still need to enable Auth and Firestore in the Firebase Console and add `Firebase.initializeApp()` in `main.dart` as above.

---

## File checklist

| Platform | Config file                  | Location in project                    |
|----------|-----------------------------|----------------------------------------|
| iOS      | `GoogleService-Info.plist`  | `ios/Runner/GoogleService-Info.plist`  |
| Android  | `google-services.json`      | `android/app/google-services.json`    |

After adding the files and uncommenting `Firebase.initializeApp()` in `main.dart`, your app is set up for Firebase (Auth and Firestore).
