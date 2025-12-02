# AzeooApp - React Native

Application React Native avec intégration Flutter pour afficher des profils.

## Structure

```
src/
  screens/
    UserIdInputScreen.tsx    # Saisie userId
    ProfileScreen.tsx         # Bouton Flutter
android/
  app/src/main/java/com/azeooapp/
    FlutterProfileActivity.kt    # Activity Flutter
    FlutterLauncherModule.kt     # Bridge natif
```

## Installation

```bash
npm install
```

## Lancement

```bash
npm start           # Metro bundler
npm run android     # Build Android
```

## Configuration

### Gradle

Le SDK Flutter est intégré en AAR depuis :
```
C:/azeoo/azeoo_flutter_sdk/build/host/outputs/repo
```

Dépendances dans `android/app/build.gradle` :
```gradle
debugImplementation 'com.azeoo.flutter_sdk:flutter_debug:1.0'
releaseImplementation 'com.azeoo.flutter_sdk:flutter_release:1.0'
```

### Navigation

2 onglets via `@react-navigation/bottom-tabs` :
- Configuration
- Profile

## Intégration Flutter

### FlutterLauncherModule

Module natif React Native qui lance l'Activity Flutter :

```typescript
const { FlutterLauncher } = NativeModules;
await FlutterLauncher.openProfile(userId);
```

### FlutterProfileActivity

Activity Android qui affiche le profil Flutter.

Communication via MethodChannel pour passer l'userId.

## Dépendances

- react-native 0.82.1
- @react-navigation/native
- @react-navigation/bottom-tabs
- react-native-screens
- react-native-safe-area-context

## Build

```bash
# Debug APK
cd android
./gradlew assembleDebug

# Release APK
./gradlew assembleRelease
```

## Notes

L'approche AAR est utilisée car React Native 0.82.1 n'est pas compatible avec le nouveau Flutter Gradle plugin.