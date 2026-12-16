import 'package:book_search/core/data/datasources/user_local_data_source.dart';
import 'package:book_search/core/data/datasources/user_remote_data_source.dart';
import 'package:book_search/core/data/repositories/user_repository_impl.dart';
import 'package:book_search/core/domain/repositories/user_repository.dart';
import 'package:book_search/core/domain/usecases/get_favorite_books.dart';
import 'package:book_search/core/domain/usecases/toggle_favorite.dart';
import 'package:book_search/network/dio_client.dart';
import 'package:book_search/features/books_search/data/repositories/book_search_reposity_impl.dart';
import 'package:book_search/features/books_search/data/services/google_books_remote_service.dart';
import 'package:book_search/features/books_search/domain/repositories/book_search_repository.dart';
import 'package:book_search/features/books_search/domain/usecases/search_books.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDependencies({String? apiKeyOverride}) async {
  var googleApiKey =
      apiKeyOverride ?? const String.fromEnvironment('GOOGLE_API_KEY');

  if (googleApiKey.isEmpty && !kIsWeb) {
    await dotenv.load();
    googleApiKey = dotenv.env['GOOGLE_API_KEY'] ?? '';
  }

  if (googleApiKey.isEmpty) {
    throw StateError('GOOGLE_API_KEY is missing.');
  }

  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(
      // aOptions: AndroidOptions(encryptedSharedPreferences: true),
    ),
  );

  // Network
  getIt.registerLazySingleton<DioClient>(
    () =>
        DioClient(baseUrl: 'https://www.googleapis.com', apiKey: googleApiKey),
  );

  // Datasources
  getIt.registerLazySingleton<GoogleBooksRemoteService>(
    () => GoogleBooksRemoteService(getIt<DioClient>()),
  );

  getIt.registerLazySingleton<UserLocalDataSource>(
    () => UserLocalDataSource(getIt<FlutterSecureStorage>()),
  );
  getIt.registerLazySingleton<UserRemoteDataSource>(
    UserRemoteDataSourceImpl.new,
  );

  // Repositories
  getIt.registerLazySingleton<BookSearchRepository>(
    () => BookSearchRepositoryImpl(getIt<GoogleBooksRemoteService>()),
  );
  getIt.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(getIt<UserLocalDataSource>()),
  );

  // Use cases
  getIt.registerFactory<SearchBooksUseCase>(
    () => SearchBooksUseCase(getIt<BookSearchRepository>()),
  );
  getIt.registerLazySingleton<GetFavoriteBooksUseCase>(
    () => GetFavoriteBooksUseCase(getIt<UserRepository>()),
  );
  getIt.registerLazySingleton<ToggleFavoriteUseCase>(
    () => ToggleFavoriteUseCase(getIt<UserRepository>()),
  );
}
