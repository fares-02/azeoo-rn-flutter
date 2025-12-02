import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/user.dart';
import '../repositories/user_repository.dart';

/// Use Case pour récupérer le profil d'un utilisateur
/// 
/// Ce use case encapsule la logique métier pour obtenir un profil utilisateur.
/// Il peut être facilement testé et réutilisé dans différentes parties de l'application.
class GetUserProfileUseCase {
  final UserRepository _repository;

  GetUserProfileUseCase(this._repository);

  /// Exécute le use case
  /// 
  /// [params] - Paramètres contenant l'userId et l'option de forceRefresh
  /// 
  /// Retourne Either<Failure, User>
  Future<Either<Failure, User>> call(GetUserProfileParams params) async {
    return await _repository.getUserProfile(
      userId: params.userId,
      forceRefresh: params.forceRefresh,
    );
  }
}

/// Paramètres pour le use case GetUserProfile
class GetUserProfileParams {
  final int userId;
  final bool forceRefresh;

  const GetUserProfileParams({
    required this.userId,
    this.forceRefresh = false,
  });
}