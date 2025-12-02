import '../../domain/entities/user.dart';

/// Modèle User pour la couche Data
/// Gère la sérialisation/désérialisation JSON
class UserModel extends User {
  const UserModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    super.email,
    super.info,
    super.pictures,
    super.accountType,
    super.points,
    super.badgesCount,
    super.gender,
    super.city,
    super.countryCode,
    super.followersCount,
    super.workoutsCount,
  });

  /// Crée un UserModel à partir d'un JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      firstName: json['first_name'] as String? ?? '',
      lastName: json['last_name'] as String? ?? '',
      email: json['email'] as String?,
      info: json['info'] as String?,
      pictures: _parsePictures(json['picture']),
      accountType: json['account_type'] as String?,
      points: json['points'] as int?,
      badgesCount: json['badges_count'] as int?,
      gender: json['gender'] as String?,
      city: _extractCity(json['city']),
      countryCode: json['country_code'] as String?,
      followersCount: json['followers_count'] as int?,
      workoutsCount: json['workouts_count'] as int?,
    );
  }

  /// Parse la liste des images de profil
  static List<UserPicture> _parsePictures(dynamic pictureJson) {
    if (pictureJson == null) return [];
    if (pictureJson is! List) return [];

    return pictureJson.map((p) {
      return UserPictureModel.fromJson(p as Map<String, dynamic>);
    }).toList();
  }

  /// Extrait la ville (peut être un objet ou une string)
  static String? _extractCity(dynamic cityJson) {
    if (cityJson == null) return null;
    if (cityJson is String) return cityJson;
    if (cityJson is Map<String, dynamic>) {
      return cityJson['value'] as String?;
    }
    return null;
  }

  /// Convertit le UserModel en JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'info': info,
      'picture': pictures.map((p) => (p as UserPictureModel).toJson()).toList(),
      'account_type': accountType,
      'points': points,
      'badges_count': badgesCount,
      'gender': gender,
      'city': city,
      'country_code': countryCode,
      'followers_count': followersCount,
      'workouts_count': workoutsCount,
    };
  }

  /// Convertit en entité User du domaine
  User toEntity() => this;
}

/// Modèle pour les images de profil
class UserPictureModel extends UserPicture {
  const UserPictureModel({
    required super.url,
    required super.label,
  });

  factory UserPictureModel.fromJson(Map<String, dynamic> json) {
    return UserPictureModel(
      url: json['url'] as String? ?? '',
      label: json['label'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'label': label,
    };
  }
}