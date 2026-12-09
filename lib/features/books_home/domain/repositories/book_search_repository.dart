import 'package:book_search/features/books_home/domain/entities/book.dart';

abstract class BookSearchRepository {
  Future<List<Book>> getBooks({
    String? query,
    int? pageNumber,
    List<String>? categories,
  });
}
