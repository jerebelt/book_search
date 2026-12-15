import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/core/domain/failures/failure.dart';
import 'package:book_search/core/domain/repositories/user_repository.dart';
import 'package:book_search/core/domain/usecases/use_case.dart';
import 'package:dartz/dartz.dart';

class GetFavoriteBooksUseCase extends UseCase<List<Book>, NoParams> {
  const GetFavoriteBooksUseCase(this._userRepository);

  final UserRepository _userRepository;

  @override
  Future<Either<Failure, List<Book>>> call(NoParams params) =>
      _userRepository.getFavoriteBooks();
}
