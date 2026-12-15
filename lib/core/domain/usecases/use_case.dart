import 'package:book_search/core/domain/failures/failure.dart';
import 'package:dartz/dartz.dart';

abstract class UseCase<Result, Params> {
  const UseCase();

  Future<Either<Failure, Result>> call(Params params);
}

class NoParams {
  const NoParams();
}
