import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/core/domain/failures/failure.dart';
import 'package:book_search/core/domain/repositories/user_repository.dart';
import 'package:book_search/core/domain/usecases/toggle_favorite.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ToggleFavoriteUseCase', () {
    late _FakeUserRepository repository;
    late ToggleFavoriteUseCase toggleFavorite;
    const book = Book(id: 'book-1', title: 'A Book');

    setUp(() {
      repository = _FakeUserRepository();
      toggleFavorite = ToggleFavoriteUseCase(repository);
    });

    test('adds a book to the beginning of favorites', () async {
      final result = await toggleFavorite(book);

      expect(result.getOrElse(() => const []), [book]);
      expect(repository.savedBooks, [book]);
    });

    test('removes a book that is already a favorite', () async {
      repository.savedBooks = [book];

      final result = await toggleFavorite(book);

      expect(result.getOrElse(() => const []), isEmpty);
      expect(repository.savedBooks, isEmpty);
    });

    test('returns the failure if favorites cannot be loaded', () async {
      repository.loadFailure = const LocalStorageFailure('load failed');

      final result = await toggleFavorite(book);

      expect(
        result.fold((failure) => failure.message, (_) => null),
        'load failed',
      );
    });

    test('returns the failure if favorites cannot be saved', () async {
      repository.saveFailure = const LocalStorageFailure('save failed');

      final result = await toggleFavorite(book);

      expect(
        result.fold((failure) => failure.message, (_) => null),
        'save failed',
      );
    });
  });
}

class _FakeUserRepository implements UserRepository {
  List<Book> savedBooks = [];
  Failure? loadFailure;
  Failure? saveFailure;

  @override
  Future<Either<Failure, List<Book>>> getFavoriteBooks() async {
    final failure = loadFailure;
    if (failure != null) return Left(failure);
    return Right(List.of(savedBooks));
  }

  @override
  Future<Either<Failure, Unit>> saveFavoriteBooks(List<Book> books) async {
    final failure = saveFailure;
    if (failure != null) return Left(failure);
    savedBooks = List.of(books);
    return const Right(unit);
  }
}
