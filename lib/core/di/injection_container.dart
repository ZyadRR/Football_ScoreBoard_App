import 'package:flutter_clean_starter/features/matches/data/datasrc/match_datasrc.dart';
import 'package:flutter_clean_starter/features/matches/data/repositories/match_repository_impl.dart';
import 'package:flutter_clean_starter/features/matches/domain/repositories/match_repository.dart';
import 'package:flutter_clean_starter/features/matches/domain/usecases/matches_usecases.dart';
import 'package:flutter_clean_starter/features/matches/presentation/bloc/match_bloc.dart';
import 'package:get_it/get_it.dart';

import '../network/dio_client.dart';

/// Global Service Locator instance shared across the application.
final GetIt sl = GetIt.instance;
const _apiToken = String.fromEnvironment('API_TOKEN');

/// Initializes all core services and feature dependency graphs.
///
/// Must be awaited in `main()` before `runApp(...)`.
Future<void> init({String baseUrl = ''}) async {
  assert(
    _apiToken.isNotEmpty,
    'API_TOKEN is missing. Run with --dart-define=API_TOKEN=your_token',
  );
  // ===========================================================================
  // Features
  // ===========================================================================
  // Register each feature module below in isolated blocks to minimize merge
  // conflicts across teammates. Follow this strict lifecycle convention:
  //
  //Feature : Matches

   sl.registerLazySingleton<MatchDatasrc>(() => MatchDatasrcImpl(sl()));

    sl.registerLazySingleton<MatchRepository>(() => MatchRepositoryImpl(sl()));

     sl.registerLazySingleton(() =>MatchesUsecases(sl()));

     sl.registerFactory(() => MatchBloc(getusecase: sl()));
  //   // Feature: <FeatureName>
  //   // BLoC / Cubit -> registerFactory (fresh instance per screen lifecycle)
  //   // sl.registerFactory(() => SampleBloc(getSampleUseCase: sl()));
  //   //
  //   // UseCases -> registerLazySingleton
  //   // sl.registerLazySingleton(() => GetSampleUseCase(sl()));
  //   //
  //   // Repository -> registerLazySingleton (bind abstract contract to impl)
  //   // sl.registerLazySingleton<SampleRepository>(
  //   //   () => SampleRepositoryImpl(remoteDataSource: sl()),
  //   // );
  //   //
  //   // DataSources -> registerLazySingleton
  //   // sl.registerLazySingleton<SampleRemoteDataSource>(
  //   //   () => SampleRemoteDataSourceImpl(dioClient: sl()),
  //   // );

  // ===========================================================================
  // Core
  // ===========================================================================
if (!sl.isRegistered<DioClient>()) {
    sl.registerLazySingleton<DioClient>(
      () => DioClient(
        baseUrl: baseUrl,
        headers: {'X-Auth-Token': _apiToken},
      ),
    );
  }

  // ===========================================================================
  // External
  // ===========================================================================
  // Register external SDKs or storage engines here (e.g., SharedPreferences,
  // Hive boxes, Firebase instances).
}
