import 'package:equatable/equatable.dart';

/// Événements du BLoC UserProfile
abstract class UserProfileEvent extends Equatable {
  const UserProfileEvent();

  @override
  List<Object?> get props => [];
}

/// Événement pour charger le profil utilisateur
class LoadUserProfile extends UserProfileEvent {
  final int userId;
  final bool forceRefresh;

  const LoadUserProfile({
    required this.userId,
    this.forceRefresh = false,
  });

  @override
  List<Object?> get props => [userId, forceRefresh];
}

/// Événement pour rafraîchir le profil (pull-to-refresh)
class RefreshUserProfile extends UserProfileEvent {
  final int userId;

  const RefreshUserProfile({required this.userId});

  @override
  List<Object?> get props => [userId];
}

/// Événement pour réinitialiser l'état
class ResetUserProfile extends UserProfileEvent {
  const ResetUserProfile();
}