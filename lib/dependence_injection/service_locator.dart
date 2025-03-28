import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:camille_teste_1/core/api_client.dart';
import 'package:camille_teste_1/app/galery/repositories/marvel_repository.dart';

final serviceLocator = GetIt.instance;

void setupServiceLocator() {
  serviceLocator.registerLazySingleton<Dio>(() => Dio());

  serviceLocator.registerLazySingleton<ApiClient>(
      () => ApiClient(serviceLocator.get<Dio>()));

  serviceLocator.registerLazySingleton<MarvelRepository>(
    () => MarvelRepository(serviceLocator.get<ApiClient>()),
  );
}
