import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../datasources/user_local_datasource.dart';
import '../datasources/user_remote_datasource.dart';

/// Implémentation concrète du UserRepository
/// Gère la stratégie de cache et les appels API
class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource _remoteDataSource;
  final UserLocalDataSource _localDataSource;

  UserRepositoryImpl(
    this._remoteDataSource,
    this._localDataSource,
  );

  @override
  Future<Either<Failure, User>> getUserProfile({
    required int userId,
    bool forceRefresh = false,
  }) async {
    // Si pas de forceRefresh, vérifie le cache
    if (!forceRefresh) {
      try {
        final isCacheValid = await _localDataSource.isCacheValid(userId);
        
        if (isCacheValid) {
          final cachedUser = await _localDataSource.getCachedUserProfile(userId);
          if (cachedUser != null) {
            print('📦 Returning cached data for user $userId');
            return Right(cachedUser);
          }
        }
      } catch (e) {
        // Ignore cache errors and continue to fetch from remote
        print('⚠️ Cache error: $e');
      }
    }

    // Appel API
    try {
      print('🌐 Fetching user $userId from API');
      final userModel = await _remoteDataSource.getUserProfile(userId);
      
      // Sauvegarde en cache
      try {
        await _localDataSource.cacheUserProfile(userModel);
        print('💾 User $userId cached successfully');
      } catch (e) {
        // Log but don't fail if cache write fails
        print('⚠️ Failed to cache user: $e');
      }

      return Right(userModel);
    } on ServerException catch (e) {
      // En cas d'erreur serveur, essayer de retourner les données en cache
      if (e.statusCode == 404) {
        return Left(NotFoundFailure(message: e.message));
      }
      
      // Tenter de récupérer depuis le cache même si expiré
      try {
        final cachedUser = await _localDataSource.getCachedUserProfile(userId);
        if (cachedUser != null) {
          print('📦 Returning stale cache due to server error');
          return Right(cachedUser);
        }
      } catch (_) {}

      if (e.statusCode == 401 || e.statusCode == 403) {
        return Left(AuthFailure(
          message: e.message,
          statusCode: e.statusCode,
        ));
      }

      return Left(ServerFailure(
        message: e.message,
        statusCode: e.statusCode,
      ));
    } on NetworkException catch (e) {
      // En cas d'erreur réseau, retourner le cache si disponible
      try {
        final cachedUser = await _localDataSource.getCachedUserProfile(userId);
        if (cachedUser != null) {
          print('📦 Returning cache due to network error');
          return Right(cachedUser);
        }
      } catch (_) {}

      return Left(NetworkFailure(message: e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<void> clearCache() async {
    await _localDataSource.clearCache();
  }
}