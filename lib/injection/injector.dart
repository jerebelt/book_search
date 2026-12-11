import 'package:book_search/core/data/user_local_datasource.dart';
import 'package:book_search/network/dio_client.dart';
import 'package:book_search/features/books_search/data/repositories/book_search_reposity_impl.dart';
import 'package:book_search/features/books_search/data/services/google_books_remote_service.dart';
import 'package:book_search/features/books_search/domain/repositories/book_search_repository.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDependencies() async {
  await dotenv.load();

  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(
      // aOptions: AndroidOptions(encryptedSharedPreferences: true),
    ),
  );

  // Network
  getIt.registerLazySingleton<DioClient>(
    () => DioClient(
      // TODO: replace this with const values file
      baseUrl: 'https://www.googleapis.com',
      apiKey: dotenv.get('GOOGLE_API_KEY', fallback: ''),
    ),
  );

  // Datasources
  getIt.registerLazySingleton<GoogleBooksRemoteService>(
    () => GoogleBooksRemoteService(),
  );

  getIt.registerLazySingleton<UserLocalDataSource>(() => UserLocalDataSource());

  // Repositories
  getIt.registerLazySingleton<BookSearchRepository>(
    () => BookSearchRepositoryImpl(),
  );
}
