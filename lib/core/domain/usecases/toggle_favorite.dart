import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/core/domain/failures/failure.dart';
import 'package:book_search/core/domain/repositories/user_repository.dart';
import 'package:book_search/core/domain/usecases/use_case.dart';
import 'package:dartz/dartz.dart';

class ToggleFavoriteUseCase extends UseCase<List<Book>, Book> {
  const ToggleFavoriteUseCase(this._userRepository);

  final UserRepository _userRepository;

  @override
  Future<Either<Failure, List<Book>>> call(Book book) async {
    final favoriteBooksResult = await _userRepository.getFavoriteBooks();

    return favoriteBooksResult.fold(Left.new, (savedBooks) async {
      final favoriteBooks = List<Book>.of(savedBooks);
      final isAlreadyFavorite = favoriteBooks.any(
        (favorite) => favorite.id == book.id,
      );

      if (isAlreadyFavorite) {
        favoriteBooks.removeWhere((favorite) => favorite.id == book.id);
      } else {
        favoriteBooks.insert(0, book);
      }

      final saveResult = await _userRepository.saveFavoriteBooks(favoriteBooks);
      return saveResult.fold(Left.new, (_) => Right(favoriteBooks));
    });
  }
}
