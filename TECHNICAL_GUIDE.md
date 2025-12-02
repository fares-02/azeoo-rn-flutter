# Notes techniques

## Architecture

```
React Native → FlutterLauncherModule → FlutterProfileActivity → Flutter SDK
```

## Communication

**MethodChannel** : `com.azeoo.flutter_sdk/profile`

React Native envoie l'userId, Flutter affiche le profil.

## Fichiers importants

### React Native
- `App.tsx` - Navigation
- `UserIdInputScreen.tsx` - Saisie
- `ProfileScreen.tsx` - Bouton Flutter

### Android
- `FlutterProfileActivity.kt` - Activity Flutter
- `FlutterLauncherModule.kt` - Bridge RN
- `FlutterPackage.kt` - Registration

### Flutter
- `flutter_bridge.dart` - Communication
- `main.dart` - Entry point

## Config Gradle

Les dépendances Flutter sont en AAR local :

```gradle
maven {
    url 'C:/azeoo/azeoo_flutter_sdk/build/host/outputs/repo'
}
```

## Pourquoi AAR ?

React Native 0.82.1 n'est pas compatible avec le nouveau Flutter Gradle plugin.

Solution : compiler Flutter en AAR et l'inclure comme dépendance Maven.

## Build

```bash
# Flutter AAR
flutter build aar --no-profile

# Android APK
cd android && ./gradlew assembleDebug
```