# ✅ Mini Duel Arena — Flutter Setup Instructions

## IMPORTANT: Follow these steps IN ORDER

---

## STEP 1 — Install Flutter (if not installed)

Download from: https://flutter.dev/docs/get-started/install/windows

After installing, add Flutter to your PATH and verify:
```bash
flutter doctor
```
All items should show ✓ before continuing.

---

## STEP 2 — Create the Flutter Project

Open a terminal wherever you want the project folder to be created, then run:

```bash
flutter create --org com.miniduelarena --project-name mini_duel_arena mini_duel_arena
```

This creates a fresh `mini_duel_arena/` folder with all Flutter internals.

---

## STEP 3 — Open in VS Code

```
File → Open Folder → select the mini_duel_arena folder
```

You should see `lib/`, `android/`, `pubspec.yaml` etc. in the Explorer.

---

## STEP 4 — Replace Files With Ours

Copy the files from this package into your Flutter project.
Replace existing files, create new ones where needed.

### Files to REPLACE (already exist in Flutter project):
```
pubspec.yaml                                          ← replace
lib/main.dart                                         ← replace
android/app/build.gradle.kts                         ← replace
android/app/src/main/AndroidManifest.xml              ← replace
android/settings.gradle.kts                          ← replace
android/build.gradle.kts                             ← replace
android/gradle.properties                            ← replace
```

### Files to CREATE (new, don't exist yet):
```
lib/core/app.dart                                     ← new file
lib/features/game/game_screen.dart                    ← new file
web/index.html                                        ← new folder + file
android/key.properties                               ← new file
docs/DEPLOY_FROM_VSCODE.md                           ← new folder + file
docs/CACHE_AND_UPDATE.md                             ← new file
```

---

## STEP 5 — Update local.properties

Open `android/local.properties` (auto-created by Flutter) and make sure it has:

**Windows example:**
```
flutter.sdk=C:\flutter
sdk.dir=C:\Users\YourName\AppData\Local\Android\Sdk
```

> Do NOT replace local.properties — just check it has the right paths.

---

## STEP 6 — Fill in key.properties

Open `android/key.properties` and replace with your keystore info:

```
storePassword=YOUR_KEYSTORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=miniduelarena
storeFile=../mini-duel-arena-keystore.jks
```

If you don't have a keystore yet, create one:
```bash
keytool -genkey -v -keystore mini-duel-arena-keystore.jks -alias miniduelarena -keyalg RSA -keysize 2048 -validity 10000
```

---

## STEP 7 — Add App Icon

Create the folder `assets/icon/` inside your project and add:
- `icon.png` — 1024×1024 px app icon
- `icon_foreground.png` — same image (for adaptive icon)

---

## STEP 8 — Install Dependencies

In VS Code terminal:
```bash
flutter pub get
```

---

## STEP 9 — Run & Test

```bash
flutter run
```

---

## STEP 10 — Build for Play Store

```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

Upload this file to Google Play Console.

---

## Project Structure After Setup

```
mini_duel_arena/
├── android/
│   ├── app/
│   │   ├── build.gradle.kts        ← replaced
│   │   └── src/main/
│   │       ├── AndroidManifest.xml ← replaced
│   │       └── kotlin/.../
│   │           └── MainActivity.kt ← replaced
│   ├── build.gradle.kts            ← replaced
│   ├── settings.gradle.kts         ← replaced
│   ├── gradle.properties           ← replaced
│   ├── key.properties              ← new (fill passwords)
│   └── local.properties            ← auto by Flutter (check paths)
├── assets/
│   └── icon/
│       ├── icon.png                ← add your icon
│       └── icon_foreground.png     ← add your icon
├── lib/
│   ├── main.dart                   ← replaced
│   ├── core/
│   │   └── app.dart                ← new
│   └── features/
│       └── game/
│           └── game_screen.dart    ← new
├── web/
│   └── index.html                  ← new (your game)
├── docs/
│   ├── DEPLOY_FROM_VSCODE.md
│   └── CACHE_AND_UPDATE.md
└── pubspec.yaml                    ← replaced
```
