import 'package:get_it/get_it.dart';
import 'package:mobile_chess/core/common/cubits/locale/locale_cubit.dart';
import 'package:mobile_chess/core/common/cubits/theme/theme_cubit.dart';

final serviceLocator = GetIt.instance;

Future<void> initDependencies() async {
  serviceLocator.registerLazySingleton(() => LocaleCubit());
  serviceLocator.registerLazySingleton(() => ThemeCubit());

  // Feature registrations go here as each feature grows a data/domain layer,
  // e.g. _initAuth() registering AuthRemoteDataSource, AuthRepository,
  // usecases, and AuthBloc — see Flutter-Clean-Architecture reference project.
}
