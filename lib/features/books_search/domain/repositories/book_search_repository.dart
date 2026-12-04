import 'package:book_search/features/books_search/domain/entities/book.dart';

abstract class BookSearchRepository {
  Future<List<Book>> getBooks({
    String? query,
    int? pageNumber,
    String? category,
  });
}
