import '../../core/errors/failures.dart';
import '../../core/network/dio_client.dart';
import '../models/user_model.dart';

/// Interface pour la source de données distante
abstract class UserRemoteDataSource {
  /// Récupère le profil utilisateur depuis l'API
  Future<UserModel> getUserProfile(int userId);
}

/// Implémentation de la source de données distante utilisant Dio
class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final DioClient _dioClient;

  UserRemoteDataSourceImpl(this._dioClient);

  @override
  Future<UserModel> getUserProfile(int userId) async {
    try {
      final response = await _dioClient.get<Map<String, dynamic>>(
        '/users/me',
        userId: userId,
      );

      if (response.data == null) {
        throw const ServerException(
          message: 'Empty response from server',
          statusCode: 500,
        );
      }

      return UserModel.fromJson(response.data!);
    } on ServerException {
      rethrow;
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw ServerException(
        message: 'Error parsing user data: ${e.toString()}',
      );
    }
  }
}