import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/core/domain/failures/failure.dart';
import 'package:book_search/core/domain/usecases/use_case.dart';
import 'package:book_search/features/books_search/domain/repositories/book_search_repository.dart';
import 'package:dartz/dartz.dart';

class SearchBooksUseCase extends UseCase<List<Book>, SearchBooksParams> {
  const SearchBooksUseCase(this._repository);

  final BookSearchRepository _repository;

  @override
  Future<Either<Failure, List<Book>>> call(SearchBooksParams params) {
    return _repository.getBooks(
      query: params.query,
      pageNumber: params.pageNumber,
      categories: params.categories,
    );
  }
}

class SearchBooksParams {
  const SearchBooksParams({
    this.query,
    this.pageNumber,
    this.categories,
  });

  final String? query;
  final int? pageNumber;
  final List<CategoriesEnum>? categories;
}
