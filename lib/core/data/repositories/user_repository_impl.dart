import 'package:book_search/core/data/datasources/user_local_data_source.dart';
import 'package:book_search/core/data/failures/data_failure.dart';
import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/core/domain/failures/failure.dart';
import 'package:book_search/core/domain/repositories/user_repository.dart';
import 'package:dartz/dartz.dart';

class UserRepositoryImpl implements UserRepository {
  const UserRepositoryImpl(this._localDataSource);

  final UserLocalDataSource _localDataSource;

  @override
  Future<Either<Failure, List<Book>>> getFavoriteBooks() async {
    final result = await _localDataSource.getSavedBooks();
    return result.fold(
      (failure) => Left(_mapFailure(failure)),
      Right.new,
    );
  }

  @override
  Future<Either<Failure, Unit>> saveFavoriteBooks(List<Book> books) async {
    final result = await _localDataSource.saveBooks(books);
    return result.fold(
      (failure) => Left(_mapFailure(failure)),
      Right.new,
    );
  }

  Failure _mapFailure(DataFailure failure) {
    return switch (failure) {
      LocalDataFailure(:final message) => LocalStorageFailure(message),
      RemoteDataFailure(:final message) => NetworkFailure(message),
      UnexpectedDataFailure(:final message) => UnexpectedFailure(message),
    };
  }
}
