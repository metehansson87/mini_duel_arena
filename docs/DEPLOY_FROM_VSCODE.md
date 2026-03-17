# 🚀 Deploy Mini Duel Arena — From VS Code to Play Store

## ✅ Prerequisites

Install these before starting:

| Tool | Version | Link |
|------|---------|------|
| Flutter SDK | 3.16+ | https://flutter.dev/docs/get-started/install |
| Android Studio | Latest | https://developer.android.com/studio |
| JDK | 17 | https://adoptium.net |
| VS Code | Latest | Already have ✓ |

### VS Code Extensions to install:
- **Flutter** (by Dart Code)
- **Dart** (by Dart Code)

---

## 📁 Step 1 — Open Project

```
File → Open Folder → select mini_duel_arena/
```

---

## ⚙️ Step 2 — Update local.properties

Open `android/local.properties` and set your actual Flutter SDK path:

**Windows:**
```
flutter.sdk=C:\flutter
sdk.dir=C:\Users\YourName\AppData\Local\Android\Sdk
```

**Mac/Linux:**
```
flutter.sdk=/Users/yourname/flutter
sdk.dir=/Users/yourname/Library/Android/sdk
```

---

## 📦 Step 3 — Install Dependencies

Open terminal in VS Code (`Ctrl + backtick`):

```bash
flutter pub get
```

---

## 🖼️ Step 4 — Add App Icon

1. Create folder: `assets/icon/`
2. Add your icon as `assets/icon/icon.png` (1024×1024 px)
3. Also add `assets/icon/icon_foreground.png` (same image, for adaptive icon)
4. Run:

```bash
flutter pub run flutter_launcher_icons
```

---

## 🔐 Step 5 — Create Keystore

Run this in terminal (only once — save the passwords!):

```bash
keytool -genkey -v -keystore mini-duel-arena-keystore.jks -alias miniduelarena -keyalg RSA -keysize 2048 -validity 10000
```

Save your details:
```
Keystore file : mini-duel-arena-keystore.jks
Key alias     : miniduelarena
Store password: (you set this)
Key password  : (you set this)
```

---

## 🔑 Step 6 — Fill key.properties

Open `android/key.properties` and fill in your passwords:

```
storePassword=YOUR_KEYSTORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=miniduelarena
storeFile=../mini-duel-arena-keystore.jks
```

---

## 📱 Step 7 — Test on Device / Emulator

Connect your Android phone (USB debugging on) or open Android Emulator, then:

```bash
flutter run
```

---

## 🏗️ Step 8 — Build Release AAB

```bash
flutter build appbundle --release
```

Output file will be at:
```
build/app/outputs/bundle/release/app-release.aab
```

---

## 🏪 Step 9 — Upload to Play Store

1. Go to https://play.google.com/console
2. Create new app → **Mini Duel Arena**
3. Fill in store listing (description, screenshots, icon)
4. Go to **Production → Create new release**
5. Upload `app-release.aab`
6. Submit for review ✓

---

## 🔄 Update Workflow (after code changes)

```bash
# 1. Edit web/index.html (your game)
# 2. Run:
flutter pub get
flutter build appbundle --release
# 3. Upload new AAB to Play Store
```

---

## ⚠️ Common Errors

| Error | Fix |
|-------|-----|
| `flutter: command not found` | Add Flutter to PATH, restart terminal |
| `SDK location not found` | Update `android/local.properties` |
| `Gradle sync failed` | Run `flutter clean` then `flutter pub get` |
| `keystore not found` | Check path in `key.properties` matches `.jks` file location |
| `minSdkVersion` error | Already set to 21 in `build.gradle.kts` ✓ |
| White/blank screen | Check `web/index.html` exists in project root |
