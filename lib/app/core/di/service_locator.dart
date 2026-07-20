import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hero_path/app/features/heros_home/data/datasources/hero_remote_data_source.dart';
import 'package:hero_path/app/features/heros_home/data/repositories/hero_repository_impl.dart';
import 'package:hero_path/app/features/heros_home/domain/repositories/i_hero_repository.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../features/heros_home/domain/usecases/get_all_heroes_usecase.dart';
import '../../features/heros_home/presentation/cubit/heros_home_cubit.dart';
import '../services/api_service.dart';
import '../services/api_service_impl.dart';

//di == Dependence Injector (GET_IT)

final sl = GetIt.instance; // sl = Service Locator

void setupServiceLocator() {
  // Dio (Network Client)

  //DATA ===========================================================================================================
  sl.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: 'https://akabab.github.io/superhero-api/api/', // <- COLOQUE SUA BASE URL AQUI
        connectTimeout: const Duration(milliseconds: 15000),
        receiveTimeout: const Duration(milliseconds: 15000),
      ),
    );

    // Adiciona o logger em modo de debug
    assert(() {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 90,
        ),
      );
      return true;
    }());

    return dio;
  });

  sl.registerLazySingleton<ApiService>(() => ApiServiceImpl(sl<Dio>()));
  //================================================================================================================

  //HEROES HOME FEATURE ============================================================================================
  sl.registerLazySingleton<IHeroRemoteDataSource>(() => HeroRemoteDataSourceImpl(sl<ApiService>()));

  sl.registerLazySingleton<IHeroRepository>(() => HeroRepositoryImpl(remoteDataSource: sl<IHeroRemoteDataSource>()));

  sl.registerLazySingleton<GetAllHeroesUseCase>(() => GetAllHeroesUseCase(sl<IHeroRepository>()));

  sl.registerFactory<HerosHomeCubit>(() => HerosHomeCubit(sl<GetAllHeroesUseCase>()));
  //================================================================================================================



}