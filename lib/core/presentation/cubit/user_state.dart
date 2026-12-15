import 'package:book_search/core/domain/entities/book.dart';
import 'package:equatable/equatable.dart';

enum UserStatus { initial, loading, success, failure }

class UserState extends Equatable {
  final List<Book> savedBooks;
  final UserStatus status;
  final String? errorMessage;

  const UserState({
    this.savedBooks = const [],
    this.status = UserStatus.initial,
    this.errorMessage,
  });

  bool isFavorite(String bookId) => savedBooks.any((b) => b.id == bookId);

  UserState copyWith({
    List<Book>? savedBooks,
    UserStatus? status,
    String? errorMessage,
    bool clearError = false,
  }) {
    return UserState(
      savedBooks: savedBooks ?? this.savedBooks,
      status: status ?? this.status,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [savedBooks, status, errorMessage];
}
