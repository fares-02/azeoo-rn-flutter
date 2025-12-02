import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/user.dart';

/// Contrat abstrait pour le repository User
/// Définit les méthodes que toute implémentation doit fournir
/// Utilise Either de dartz pour la gestion fonctionnelle des erreurs
abstract class UserRepository {
  /// Récupère le profil d'un utilisateur par son ID
  /// 
  /// [userId] - L'identifiant de l'utilisateur à récupérer
  /// [forceRefresh] - Si true, ignore le cache et force un appel API
  /// 
  /// Retourne Either<Failure, User>:
  /// - Left(Failure) en cas d'erreur
  /// - Right(User) en cas de succès
  Future<Either<Failure, User>> getUserProfile({
    required int userId,
    bool forceRefresh = false,
  });

  /// Efface le cache du profil utilisateur
  Future<void> clearCache();
}