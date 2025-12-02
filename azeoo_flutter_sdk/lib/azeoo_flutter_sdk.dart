/// AZEOO Flutter SDK
/// 
/// SDK permettant d'afficher le profil d'un utilisateur AZEOO.
/// Ce SDK peut être intégré dans des applications React Native, Android natif ou iOS natif.
library azeoo_flutter_sdk;

import 'package:flutter/material.dart';
import 'src/core/di/service_locator.dart';
import 'src/presentation/bloc/user_profile_bloc.dart';
import 'src/presentation/pages/profile_page.dart';

// Exports pour utilisation externe
export 'src/domain/entities/user.dart';
export 'src/presentation/bloc/user_profile_bloc.dart';
export 'src/presentation/bloc/user_profile_event.dart';
export 'src/presentation/bloc/user_profile_state.dart';

/// Classe principale du SDK AZEOO
/// 
/// Fournit les méthodes pour initialiser le SDK et afficher le profil utilisateur.
class AzeooSDK {
  static bool _isInitialized = false;

  AzeooSDK._();

  /// Initialise le SDK
  /// 
  /// Doit être appelé une seule fois au démarrage de l'application.
  /// Cette méthode configure l'injection de dépendances.
  /// 
  /// ```dart
  /// void main() async {
  ///   WidgetsFlutterBinding.ensureInitialized();
  ///   await AzeooSDK.initialize();
  ///   runApp(MyApp());
  /// }
  /// ```
  static Future<void> initialize() async {
    if (_isInitialized) {
      print('⚠️ AzeooSDK is already initialized');
      return;
    }

    WidgetsFlutterBinding.ensureInitialized();
    await initializeDependencies();
    _isInitialized = true;
    print('✅ AzeooSDK initialized successfully');
  }

  /// Vérifie si le SDK est initialisé
  static bool get isInitialized => _isInitialized;

  /// Crée et retourne un widget affichant le profil d'un utilisateur
  /// 
  /// [userId] - L'identifiant de l'utilisateur à afficher
  /// 
  /// Retourne un Widget contenant la page de profil complète
  /// 
  /// ```dart
  /// // Dans votre application
  /// AzeooSDK.showProfile(userId: 1)
  /// ```
  static Widget showProfile({required int userId}) {
    _ensureInitialized();
    
    final bloc = getIt<UserProfileBloc>();
    return ProfilePage(
      userId: userId,
      bloc: bloc,
    );
  }

  /// Crée une instance de BLoC pour le profil utilisateur
  /// 
  /// Utile pour une gestion plus fine de l'état dans l'application hôte
  /// 
  /// ```dart
  /// final bloc = AzeooSDK.createProfileBloc();
  /// bloc.add(LoadUserProfile(userId: 1));
  /// ```
  static UserProfileBloc createProfileBloc() {
    _ensureInitialized();
    return getIt<UserProfileBloc>();
  }

  /// Vérifie que le SDK est initialisé, sinon lance une erreur
  static void _ensureInitialized() {
    if (!_isInitialized) {
      throw StateError(
        'AzeooSDK is not initialized. Call AzeooSDK.initialize() first.',
      );
    }
  }
}