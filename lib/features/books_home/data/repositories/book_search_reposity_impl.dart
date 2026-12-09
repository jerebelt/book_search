import 'package:book_search/core/injection/injector.dart';
import 'package:book_search/features/books_home/data/services/google_books_remote_service.dart';
import 'package:book_search/features/books_home/domain/entities/book.dart';
import 'package:book_search/features/books_home/domain/repositories/book_search_repository.dart';

class BookSearchRepositoryImpl implements BookSearchRepository {
  late final GoogleBooksRemoteService _remoteApiService =
      getIt<GoogleBooksRemoteService>();

  @override
  Future<List<Book>> getBooks({
    String? query,
    int? pageNumber,
    String? category,
  }) async {
    final rawModels = await _remoteApiService.fetchBooks(
      categories: [category!],
      page: 1,
      query: '',
    );
    // 2. Priorizamos los que tienen portada (sobre los modelos livianos)
    final sortedModels = [...rawModels]
      ..sort((a, b) {
        final aHasCover =
            a.volumeInfo.imageLinks?.thumbnail != null ||
            a.volumeInfo.imageLinks?.smallThumbnail != null;
        final bHasCover =
            b.volumeInfo.imageLinks?.thumbnail != null ||
            b.volumeInfo.imageLinks?.smallThumbnail != null;
        if (aHasCover == bHasCover) return 0;
        return aHasCover ? -1 : 1;
      });

    // 3. Una sola pasada: deduplicamos y convertimos a Entity solo los válidos
    final seen = <String>{};
    final books = <Book>[];

    for (final model in sortedModels) {
      final title = model.volumeInfo.title.toLowerCase().trim();
      final firstAuthor = (model.volumeInfo.authors?.isNotEmpty ?? false)
          ? model.volumeInfo.authors!.first.toLowerCase().trim()
          : '';
      final normalizedKey = '${title}_$firstAuthor';

      if (seen.add(normalizedKey)) {
        books.add(
          model.toEntity(),
        ); // ✅ Solo se ejecuta para los libros finales
      }
    }
    return books;
  }
}
