# AZEOO Flutter SDK

Module Flutter pour afficher les profils utilisateurs AZEOO.

## Structure

```
lib/
  azeoo_flutter_sdk.dart       # API publique
  main.dart                     # Entry point
  src/
    core/                       # Utils communs
    domain/                     # Logique métier
    data/                       # Accès données
    presentation/
      flutter_bridge.dart       # Communication React Native
```

## Utilisation dans Flutter

```dart
import 'package:azeoo_flutter_sdk/azeoo_flutter_sdk.dart';

void main() {
  AzeooSDK.initialize();
  runApp(MyApp());
}

// Afficher un profil
Widget profile = AzeooSDK.showProfile(userId: 1);
```

## Intégration React Native

### 1. Build AAR

```bash
flutter build aar --no-profile
```

Génère les AAR dans `build/host/outputs/repo/`

### 2. Config Gradle

```gradle
repositories {
    maven {
        url '../azeoo_flutter_sdk/build/host/outputs/repo'
    }
    maven {
        url 'https://storage.googleapis.com/download.flutter.io'
    }
}

dependencies {
    debugImplementation 'com.azeoo.flutter_sdk:flutter_debug:1.0'
    releaseImplementation 'com.azeoo.flutter_sdk:flutter_release:1.0'
}
```

### 3. Communication

Le bridge `flutter_bridge.dart` gère la communication via MethodChannel :

```dart
// Channel name
'com.azeoo.flutter_sdk/profile'

// Méthode
setUserId(int userId)
```

## Architecture

Clean Architecture avec 3 couches :
- **Domain** : Entities, Use cases, Repositories
- **Data** : Models, Data sources, Implémentations
- **Presentation** : UI, BLoC, Widgets

## Dépendances

- flutter_bloc
- equatable
- dartz
- http
- get_it

## Build

```bash
# Debug
flutter build aar --debug

# Release
flutter build aar --release

# Sans profiling
flutter build aar --no-profile
```

## Notes

Le SDK utilise BLoC pour la gestion d'état et suit le pattern Clean Architecture.