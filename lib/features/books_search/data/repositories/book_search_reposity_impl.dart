import 'package:book_search/core/data/failures/data_failure.dart';
import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/core/domain/failures/failure.dart';
import 'package:book_search/features/books_search/data/services/google_books_remote_service.dart';
import 'package:book_search/features/books_search/domain/repositories/book_search_repository.dart';
import 'package:dartz/dartz.dart';

class BookSearchRepositoryImpl implements BookSearchRepository {
  const BookSearchRepositoryImpl(this._remoteApiService);

  final GoogleBooksRemoteService _remoteApiService;

  @override
  Future<Either<Failure, List<Book>>> getBooks({
    String? query,
    int? pageNumber,
    List<CategoriesEnum>? categories,
  }) async {
    final result = await _remoteApiService.fetchBooks(
      categories: categories ?? const [],
      page: pageNumber ?? 1,
      query: query ?? '',
    );

    return result.fold((failure) => Left(_mapFailure(failure)), (rawModels) {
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

      final seen = <String>{};
      final books = <Book>[];

      for (final model in sortedModels) {
        final title = model.volumeInfo.title.toLowerCase().trim();
        final firstAuthor = (model.volumeInfo.authors?.isNotEmpty ?? false)
            ? model.volumeInfo.authors!.first.toLowerCase().trim()
            : '';
        final normalizedKey = '${title}_$firstAuthor';

        if (seen.add(normalizedKey)) {
          books.add(model.toEntity());
        }
      }

      return Right(books);
    });
  }

  Failure _mapFailure(DataFailure failure) {
    return switch (failure) {
      RemoteDataFailure(:final message) => NetworkFailure(message),
      LocalDataFailure(:final message) => LocalStorageFailure(message),
      UnexpectedDataFailure(:final message) => UnexpectedFailure(message),
    };
  }
}
