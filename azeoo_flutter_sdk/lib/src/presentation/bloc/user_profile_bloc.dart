import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_user_profile.dart';
import 'user_profile_event.dart';
import 'user_profile_state.dart';

/// BLoC pour la gestion du profil utilisateur
/// 
/// Gère les états de chargement, succès et erreur pour l'affichage du profil.
/// Utilise le pattern BLoC pour une séparation claire entre UI et logique métier.
class UserProfileBloc extends Bloc<UserProfileEvent, UserProfileState> {
  final GetUserProfileUseCase _getUserProfileUseCase;

  UserProfileBloc(this._getUserProfileUseCase) : super(const UserProfileInitial()) {
    on<LoadUserProfile>(_onLoadUserProfile);
    on<RefreshUserProfile>(_onRefreshUserProfile);
    on<ResetUserProfile>(_onResetUserProfile);
  }

  /// Gère l'événement de chargement du profil
  Future<void> _onLoadUserProfile(
    LoadUserProfile event,
    Emitter<UserProfileState> emit,
  ) async {
    // Émet l'état de chargement seulement si on n'a pas déjà de données
    if (state is! UserProfileLoaded) {
      emit(const UserProfileLoading());
    }

    final result = await _getUserProfileUseCase(
      GetUserProfileParams(
        userId: event.userId,
        forceRefresh: event.forceRefresh,
      ),
    );

    result.fold(
      (failure) => emit(UserProfileError(
        message: failure.message,
        errorCode: failure.statusCode,
        canRetry: failure.statusCode != 404,
      )),
      (user) => emit(UserProfileLoaded(user: user)),
    );
  }

  /// Gère l'événement de rafraîchissement (pull-to-refresh)
  Future<void> _onRefreshUserProfile(
    RefreshUserProfile event,
    Emitter<UserProfileState> emit,
  ) async {
    // Si on a déjà des données, on indique qu'on rafraîchit
    if (state is UserProfileLoaded) {
      emit((state as UserProfileLoaded).copyWith(isRefreshing: true));
    }

    final result = await _getUserProfileUseCase(
      GetUserProfileParams(
        userId: event.userId,
        forceRefresh: true,
      ),
    );

    result.fold(
      (failure) {
        // En cas d'erreur de refresh, on garde les anciennes données si disponibles
        if (state is UserProfileLoaded) {
          emit((state as UserProfileLoaded).copyWith(isRefreshing: false));
        } else {
          emit(UserProfileError(
            message: failure.message,
            errorCode: failure.statusCode,
          ));
        }
      },
      (user) => emit(UserProfileLoaded(user: user)),
    );
  }

  /// Réinitialise l'état du BLoC
  Future<void> _onResetUserProfile(
    ResetUserProfile event,
    Emitter<UserProfileState> emit,
  ) async {
    emit(const UserProfileInitial());
  }
}