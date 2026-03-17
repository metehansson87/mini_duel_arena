# 🔄 Cache & Update Guide — Mini Duel Arena

## How Updates Work

When you update `web/index.html` (your game), Flutter bundles it inside the app automatically on the next build. No extra cache-busting needed.

---

## Updating the Game

### 1. Edit the game
Make your changes in `web/index.html`.

### 2. Bump the version
Open `pubspec.yaml` and update the version:

```yaml
# Format: version_name+version_code
version: 1.0.1+2   # name=1.0.1, code=2
version: 1.1.0+3   # name=1.1.0, code=3
```

Play Store requires `version_code` to increase with every upload.

### 3. Clean and rebuild

```bash
flutter clean
flutter pub get
flutter build appbundle --release
```

### 4. Upload to Play Store
Upload the new `app-release.aab` to Play Console → Production → New release.

---

## Version Naming Convention

| Change Type | Example |
|-------------|---------|
| Bug fix | 1.0.0 → 1.0.1 |
| New mini-game | 1.0.1 → 1.1.0 |
| Major update | 1.1.0 → 2.0.0 |

---

## Clearing WebView Cache (if needed)

If users report stale content, add this to `game_screen.dart` inside `onLoadStop`:

```dart
onLoadStart: (controller, url) {
  controller.clearCache();
  setState(() => _isLoading = true);
},
```

---

## Debug vs Release

```bash
# Debug (testing on device, hot reload works)
flutter run

# Release (for Play Store)
flutter build appbundle --release

# Release APK (for direct install/testing)
flutter build apk --release
```

---

## Check Flutter Doctor

Run this anytime something breaks:

```bash
flutter doctor -v
```

All items should show ✓. Fix any ✗ items before building.
