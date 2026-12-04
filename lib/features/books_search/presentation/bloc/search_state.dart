part of 'search_bloc.dart';

enum SearchStatus { initial, success, failure }

final class SearchState extends Equatable {
  const SearchState({
    this.status = SearchStatus.initial,
    this.books = const <Book>[],
    this.hasReachedMax = false,
    required this.pageNumber,
    required this.category,
  });

  final SearchStatus status;
  final List<Book> books;
  final bool hasReachedMax;
  final int pageNumber;
  final String category;

  SearchState copyWith({
    SearchStatus? status,
    List<Book>? books,
    bool? hasReachedMax,
    int? pageNumber,
    String? category,
  }) {
    return SearchState(
      status: status ?? this.status,
      books: books ?? this.books,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      pageNumber: pageNumber ?? this.pageNumber,
      category: category ?? this.category,
    );
  }

  @override
  String toString() {
    return '''Search { status: $status, hasReachedMax: $hasReachedMax, books: ${books.length}, pageNumber: $pageNumber }''';
  }

  @override
  List<Object> get props => [status, books, hasReachedMax, pageNumber];
}
