import 'package:book_search/core/di/injector.dart';
import 'package:book_search/features/books_search/data/services/open_library_service.dart';
import 'package:book_search/features/books_search/domain/entities/book.dart';
import 'package:book_search/features/books_search/domain/repositories/book_search_repository.dart';

class BookSearchRepositoryImpl implements BookSearchRepository {
  late final OpenLibraryService _remoteApiService = getIt<OpenLibraryService>();

  @override
  Future<List<Book>> getBooks({
    String? query,
    int? pageNumber,
    String? category,
  }) async {
    final response = await _remoteApiService.fetchBooks(
      page: pageNumber,
      category: category,
    );
    return response;
  }
}
