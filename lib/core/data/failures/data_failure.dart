sealed class DataFailure {
  const DataFailure(this.message);

  final String message;
}

final class LocalDataFailure extends DataFailure {
  const LocalDataFailure(super.message);
}

final class RemoteDataFailure extends DataFailure {
  const RemoteDataFailure(super.message);
}

final class UnexpectedDataFailure extends DataFailure {
  const UnexpectedDataFailure(super.message);
}
