import 'package:equatable/equatable.dart';
import '../../domain/entities/user.dart';

/// États du BLoC UserProfile
abstract class UserProfileState extends Equatable {
  const UserProfileState();

  @override
  List<Object?> get props => [];
}

/// État initial
class UserProfileInitial extends UserProfileState {
  const UserProfileInitial();
}

/// État de chargement
class UserProfileLoading extends UserProfileState {
  const UserProfileLoading();
}

/// État de succès avec les données utilisateur
class UserProfileLoaded extends UserProfileState {
  final User user;
  final bool isRefreshing;

  const UserProfileLoaded({
    required this.user,
    this.isRefreshing = false,
  });

  /// Crée une copie avec les nouvelles valeurs
  UserProfileLoaded copyWith({
    User? user,
    bool? isRefreshing,
  }) {
    return UserProfileLoaded(
      user: user ?? this.user,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }

  @override
  List<Object?> get props => [user, isRefreshing];
}

/// État d'erreur
class UserProfileError extends UserProfileState {
  final String message;
  final int? errorCode;
  final bool canRetry;

  const UserProfileError({
    required this.message,
    this.errorCode,
    this.canRetry = true,
  });

  @override
  List<Object?> get props => [message, errorCode, canRetry];
}