import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/datasources/user_local_datasource.dart';
import '../../data/datasources/user_remote_datasource.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/usecases/get_user_profile.dart';
import '../../presentation/bloc/user_profile_bloc.dart';
import '../network/dio_client.dart';

/// Instance globale de GetIt pour l'injection de dépendances
final GetIt getIt = GetIt.instance;

/// Initialise toutes les dépendances de l'application
/// Doit être appelé au démarrage de l'application
Future<void> initializeDependencies() async {
  // ===== External Dependencies =====
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  // ===== Core =====
  getIt.registerLazySingleton<DioClient>(() => DioClient());

  // ===== Data Sources =====
  getIt.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<UserLocalDataSource>(
    () => UserLocalDataSourceImpl(getIt<SharedPreferences>()),
  );

  // ===== Repositories =====
  getIt.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(
      getIt<UserRemoteDataSource>(),
      getIt<UserLocalDataSource>(),
    ),
  );

  // ===== Use Cases =====
  getIt.registerLazySingleton<GetUserProfileUseCase>(
    () => GetUserProfileUseCase(getIt<UserRepository>()),
  );

  // ===== BLoCs =====
  // Factory car chaque écran peut avoir sa propre instance
  getIt.registerFactory<UserProfileBloc>(
    () => UserProfileBloc(getIt<GetUserProfileUseCase>()),
  );
}

/// Réinitialise toutes les dépendances (utile pour les tests)
Future<void> resetDependencies() async {
  await getIt.reset();
}