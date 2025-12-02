/// Configuration de l'application SDK
/// Contient les constantes et paramètres de configuration
class AppConfig {
  AppConfig._();

  /// URL de base de l'API AZEOO
  static const String baseUrl = 'https://api.azeoo.dev/v1';

  /// Token d'authentification API
  static const String apiToken =
      'api_474758da8532e795f63bc4e5e6beca7298379993f65bb861f2e8e13c352cc4dcebcc3b10961a5c369edb05fbc0b0053cf63df1c53d9ddd7e4e5d680beb514d20';

  /// Durée de validité du cache (5 minutes)
  static const Duration cacheDuration = Duration(minutes: 5);

  /// Langue acceptée pour les réponses API
  static const String acceptLanguage = 'fr-FR';

  /// Timeout pour les requêtes HTTP
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}