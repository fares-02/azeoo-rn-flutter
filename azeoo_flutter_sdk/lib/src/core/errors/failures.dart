import 'package:equatable/equatable.dart';

/// Classe abstraite représentant une erreur dans l'application
/// Utilise Equatable pour la comparaison d'objets
abstract class Failure extends Equatable {
  final String message;
  final int? statusCode;

  const Failure({
    required this.message,
    this.statusCode,
  });

  @override
  List<Object?> get props => [message, statusCode];
}

/// Erreur de serveur (codes 5xx)
class ServerFailure extends Failure {
  const ServerFailure({
    super.message = 'Une erreur serveur est survenue. Veuillez réessayer.',
    super.statusCode,
  });
}

/// Erreur réseau (pas de connexion)
class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'Impossible de se connecter au réseau. Vérifiez votre connexion internet.',
    super.statusCode,
  });
}

/// Erreur de cache
class CacheFailure extends Failure {
  const CacheFailure({
    super.message = 'Erreur lors de la récupération des données en cache.',
    super.statusCode,
  });
}

/// Erreur d'authentification (codes 401, 403)
class AuthFailure extends Failure {
  const AuthFailure({
    super.message = 'Erreur d\'authentification. Veuillez vous reconnecter.',
    super.statusCode,
  });
}

/// Ressource non trouvée (code 404)
class NotFoundFailure extends Failure {
  const NotFoundFailure({
    super.message = 'La ressource demandée n\'a pas été trouvée.',
    super.statusCode = 404,
  });
}

/// Erreur de parsing JSON
class ParsingFailure extends Failure {
  const ParsingFailure({
    super.message = 'Erreur lors de l\'analyse des données.',
    super.statusCode,
  });
}

/// Erreur générique
class UnexpectedFailure extends Failure {
  const UnexpectedFailure({
    super.message = 'Une erreur inattendue est survenue.',
    super.statusCode,
  });
}

/// Exception personnalisée pour les erreurs serveur
class ServerException implements Exception {
  final String message;
  final int? statusCode;

  const ServerException({
    this.message = 'Server error occurred',
    this.statusCode,
  });

  @override
  String toString() => 'ServerException: $message (code: $statusCode)';
}

/// Exception pour les erreurs de cache
class CacheException implements Exception {
  final String message;

  const CacheException({this.message = 'Cache error occurred'});

  @override
  String toString() => 'CacheException: $message';
}

/// Exception pour les erreurs réseau
class NetworkException implements Exception {
  final String message;

  const NetworkException({this.message = 'Network error occurred'});

  @override
  String toString() => 'NetworkException: $message';
}