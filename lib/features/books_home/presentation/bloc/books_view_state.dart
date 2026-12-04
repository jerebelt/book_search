part of 'books_view_bloc.dart';

enum BooksViewStatus { initial, success, failure }

final class BooksViewState extends Equatable {
  const BooksViewState({
    this.status = BooksViewStatus.initial,
    this.books = const <Book>[],
    this.hasReachedMax = false,
    required this.pageNumber,
    required this.category,
  });

  final BooksViewStatus status;
  final List<Book> books;
  final bool hasReachedMax;
  final int pageNumber;
  final String category;

  BooksViewState copyWith({
    BooksViewStatus? status,
    List<Book>? books,
    bool? hasReachedMax,
    int? pageNumber,
    String? category,
  }) {
    return BooksViewState(
      status: status ?? this.status,
      books: books ?? this.books,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      pageNumber: pageNumber ?? this.pageNumber,
      category: category ?? this.category,
    );
  }

  @override
  String toString() {
    return '''BooksView { status: $status, hasReachedMax: $hasReachedMax, books: ${books.length}, pageNumber: $pageNumber }''';
  }

  @override
  List<Object> get props => [status, books, hasReachedMax, pageNumber];
}
