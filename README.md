# Projet AZEOO - React Native + Flutter

Intégration d'un module Flutter dans React Native pour afficher des profils utilisateur.

## Structure

- `AzeooApp/` - App React Native
- `azeoo_flutter_sdk/` - Module Flutter

## Installation

```bash
# Flutter SDK
cd azeoo_flutter_sdk
flutter build aar --no-profile

# React Native
cd ../AzeooApp
npm install
npm start
npm run android
```

## Utilisation

L'app a 2 onglets :
- Configuration : saisir un userId
- Profile : afficher le profil via Flutter

Testez avec userId 1 ou 3.

## Notes

L'approche AAR a été choisie pour éviter les conflits Gradle entre Flutter et React Native 0.82.1.

La communication se fait via MethodChannel entre React Native et Flutter.