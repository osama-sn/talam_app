import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:talam_app/core/services/subapase_service.dart';
import 'package:talam_app/core/theme/controller/theme_cubit.dart';
import 'package:talam_app/features/auth/data/datasource/auth_remote_datasource.dart';
import 'package:talam_app/features/auth/persentation/cubit/auth_cubit.dart';
import 'package:talam_app/features/auth/repository/auth_repository.dart';
import 'package:talam_app/features/auth/repository/auth_repository_imp.dart';
import 'package:talam_app/routes/app_router.dart';


final sl = GetIt.instance;

Future<void> init() async {
  // External
  sl.registerLazySingleton(()=> AppRouter());
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  // Services
  sl.registerLazySingleton(() => SupabaseService());

  // Auth Feature
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDatasourceImpl(sl()),
  );
  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImp(sl()),
  );

  sl.registerFactory(() => AuthCubit(sl()));

  // Theme
  sl.registerFactory(() => ThemeCubit(sl()));
}
