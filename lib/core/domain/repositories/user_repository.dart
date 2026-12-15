import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/core/domain/failures/failure.dart';
import 'package:dartz/dartz.dart';

abstract interface class UserRepository {
  Future<Either<Failure, List<Book>>> getFavoriteBooks();

  Future<Either<Failure, Unit>> saveFavoriteBooks(List<Book> books);
}
