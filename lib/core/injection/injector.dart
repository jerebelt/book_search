import 'package:book_search/core/network/dio_client.dart';
import 'package:book_search/features/books_home/data/repositories/book_search_reposity_impl.dart';
import 'package:book_search/features/books_home/data/services/google_books_remote_service.dart';
import 'package:book_search/features/books_home/domain/repositories/book_search_repository.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupDependencies() async {
  await dotenv.load();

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

  // Repositories
  getIt.registerLazySingleton<BookSearchRepository>(
    () => BookSearchRepositoryImpl(),
  );
}
