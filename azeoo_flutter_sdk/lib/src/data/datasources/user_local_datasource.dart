import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/config/app_config.dart';
import '../../core/errors/failures.dart';
import '../models/user_model.dart';

/// Interface pour la source de données locale (cache)
abstract class UserLocalDataSource {
  /// Récupère le profil utilisateur depuis le cache
  Future<UserModel?> getCachedUserProfile(int userId);

  /// Sauvegarde le profil utilisateur dans le cache
  Future<void> cacheUserProfile(UserModel user);

  /// Vérifie si le cache est valide
  Future<bool> isCacheValid(int userId);

  /// Efface le cache
  Future<void> clearCache();
}

/// Implémentation utilisant SharedPreferences
class UserLocalDataSourceImpl implements UserLocalDataSource {
  final SharedPreferences _sharedPreferences;

  static const String _userCacheKeyPrefix = 'CACHED_USER_';
  static const String _userCacheTimestampPrefix = 'CACHED_USER_TIMESTAMP_';

  UserLocalDataSourceImpl(this._sharedPreferences);

  @override
  Future<UserModel?> getCachedUserProfile(int userId) async {
    try {
      final jsonString = _sharedPreferences.getString('$_userCacheKeyPrefix$userId');
      
      if (jsonString == null) {
        return null;
      }

      final jsonMap = json.decode(jsonString) as Map<String, dynamic>;
      return UserModel.fromJson(jsonMap);
    } catch (e) {
      throw CacheException(message: 'Error reading cache: ${e.toString()}');
    }
  }

  @override
  Future<void> cacheUserProfile(UserModel user) async {
    try {
      final jsonString = json.encode(user.toJson());
      await _sharedPreferences.setString('$_userCacheKeyPrefix${user.id}', jsonString);
      await _sharedPreferences.setInt(
        '$_userCacheTimestampPrefix${user.id}',
        DateTime.now().millisecondsSinceEpoch,
      );
    } catch (e) {
      throw CacheException(message: 'Error writing cache: ${e.toString()}');
    }
  }

  @override
  Future<bool> isCacheValid(int userId) async {
    try {
      final timestamp = _sharedPreferences.getInt('$_userCacheTimestampPrefix$userId');
      
      if (timestamp == null) {
        return false;
      }

      final cacheTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
      final now = DateTime.now();
      final difference = now.difference(cacheTime);

      return difference < AppConfig.cacheDuration;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<void> clearCache() async {
    try {
      final keys = _sharedPreferences.getKeys();
      for (final key in keys) {
        if (key.startsWith(_userCacheKeyPrefix) || 
            key.startsWith(_userCacheTimestampPrefix)) {
          await _sharedPreferences.remove(key);
        }
      }
    } catch (e) {
      throw CacheException(message: 'Error clearing cache: ${e.toString()}');
    }
  }
}