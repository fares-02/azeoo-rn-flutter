# Démarrage rapide

## Prérequis
- Node.js
- Flutter SDK
- Android Studio

## Étapes

1. **Build Flutter**
```bash
cd azeoo_flutter_sdk
flutter build aar --no-profile
```

2. **Installer dépendances**
```bash
cd ../AzeooApp
npm install
```

3. **Lancer**
```bash
npm start
npm run android
```

## Problèmes fréquents

**Build échoue** → `cd android && ./gradlew clean`

**AAR introuvable** → Reconstruire le Flutter AAR

**Metro crash** → `npx react-native start --reset-cache`