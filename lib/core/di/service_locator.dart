import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../network/dio_client.dart';

import '../../feature/main_screen/data/data_sources/news_remote_data_source.dart';
import '../../feature/main_screen/data/data_sources/news_remote_data_source_impl.dart';
import '../../feature/main_screen/data/repositories/news_repository_impl.dart';

import '../../feature/main_screen/domain/repositories/news_repository.dart';

import '../../feature/main_screen/domain/use_cases/get_all_news_use_case.dart';
import '../../feature/main_screen/domain/use_cases/get_sports_news_use_case.dart';
import '../../feature/main_screen/domain/use_cases/get_bitcoin_news_use_case.dart';
import '../../feature/main_screen/domain/use_cases/get_entertainment_news_use_case.dart';
import '../../feature/main_screen/domain/use_cases/get_busniess_news_use_case.dart';

import '../../feature/main_screen/presentation/view_model/news_cubit.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<DioClient>(() => DioClient());

  getIt.registerLazySingleton<Dio>(() => getIt<DioClient>().dio);

  getIt.registerLazySingleton<NewsRemoteDataSource>(
    () => NewsRemoteDataSourceImpl(dio: getIt<Dio>()),
  );

  getIt.registerLazySingleton<NewsRepository>(
    () => NewsRepositoryImpl(remoteDataSource: getIt<NewsRemoteDataSource>()),
  );

  getIt.registerLazySingleton(() => GetAllNewsUseCase(getIt<NewsRepository>()));

  getIt.registerLazySingleton(
    () => GetSportsNewsUseCase(getIt<NewsRepository>()),
  );

  getIt.registerLazySingleton(
    () => GetBitcoinNewsUseCase(getIt<NewsRepository>()),
  );

  getIt.registerLazySingleton(
    () => GetEntertainmentNewsUseCase(getIt<NewsRepository>()),
  );

  getIt.registerLazySingleton(
    () => GetBusinessNewsUseCase(getIt<NewsRepository>()),
  );

  getIt.registerFactory(
    () => NewsCubit(
      getAllNewsUseCase: getIt<GetAllNewsUseCase>(),
      getSportsNewsUseCase: getIt<GetSportsNewsUseCase>(),
      getBitcoinNewsUseCase: getIt<GetBitcoinNewsUseCase>(),
      getEntertainmentNewsUseCase: getIt<GetEntertainmentNewsUseCase>(),
      getBusinessNewsUseCase: getIt<GetBusinessNewsUseCase>(),
    ),
  );
}
