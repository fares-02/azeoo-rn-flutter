import 'package:equatable/equatable.dart';

/// Entité User représentant un utilisateur dans le domaine
/// Cette classe est indépendante de toute implémentation externe
class User extends Equatable {
  final int id;
  final String firstName;
  final String lastName;
  final String? email;
  final String? info;
  final List<UserPicture> pictures;
  final String? accountType;
  final int? points;
  final int? badgesCount;
  final String? gender;
  final String? city;
  final String? countryCode;
  final int? followersCount;
  final int? workoutsCount;

  const User({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.email,
    this.info,
    this.pictures = const [],
    this.accountType,
    this.points,
    this.badgesCount,
    this.gender,
    this.city,
    this.countryCode,
    this.followersCount,
    this.workoutsCount,
  });

  /// Retourne le nom complet de l'utilisateur
  String get fullName => '$firstName $lastName';

  /// Retourne l'URL de l'avatar en taille thumbnail
  String? get thumbnailUrl {
    try {
      return pictures.firstWhere((p) => p.label == 'thumbnail').url;
    } catch (_) {
      return pictures.isNotEmpty ? pictures.first.url : null;
    }
  }

  /// Retourne l'URL de l'avatar en grande taille
  String? get largeAvatarUrl {
    try {
      return pictures.firstWhere((p) => p.label == 'large').url;
    } catch (_) {
      return thumbnailUrl;
    }
  }

  /// Retourne l'URL de l'avatar en taille small
  String? get smallAvatarUrl {
    try {
      return pictures.firstWhere((p) => p.label == 'small').url;
    } catch (_) {
      return thumbnailUrl;
    }
  }

  @override
  List<Object?> get props => [
        id,
        firstName,
        lastName,
        email,
        info,
        pictures,
        accountType,
        points,
        badgesCount,
        gender,
        city,
        countryCode,
        followersCount,
        workoutsCount,
      ];
}

/// Représente une image de profil utilisateur
class UserPicture extends Equatable {
  final String url;
  final String label;

  const UserPicture({
    required this.url,
    required this.label,
  });

  @override
  List<Object?> get props => [url, label];
}