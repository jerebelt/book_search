import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/core/domain/failures/failure.dart';
import 'package:dartz/dartz.dart';

abstract class BookSearchRepository {
  Future<Either<Failure, List<Book>>> getBooks({
    String? query,
    int? pageNumber,
    List<CategoriesEnum>? categories,
  });
}
