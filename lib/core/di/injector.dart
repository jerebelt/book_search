import 'package:book_search/features/books_search/data/repositories/book_search_reposity_impl.dart';
import 'package:book_search/features/books_search/data/services/open_library_service.dart';
import 'package:book_search/features/books_search/domain/repositories/book_search_repository.dart';
import 'package:get_it/get_it.dart';

final GetIt getIt = GetIt.instance;

void setupDependencies() {
  // Datasources
  getIt.registerLazySingleton<OpenLibraryService>(() => OpenLibraryService());

  // Repositories
  getIt.registerLazySingleton<BookSearchRepository>(
    () => BookSearchRepositoryImpl(),
  );
}
