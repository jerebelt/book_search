import 'package:book_search/core/domain/entities/book.dart';
import 'package:equatable/equatable.dart';

class UserState extends Equatable {
  final List<Book> savedBooks;

  const UserState({this.savedBooks = const []});

  bool isFavorite(String bookId) => savedBooks.any((b) => b.id == bookId);

  UserState copyWith({List<Book>? savedBooks}) {
    return UserState(savedBooks: savedBooks ?? this.savedBooks);
  }

  @override
  List<Object?> get props => [savedBooks];
}
