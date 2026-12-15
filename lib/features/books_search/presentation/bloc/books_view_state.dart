part of 'books_view_bloc.dart';

enum BooksViewStatus { initial, success, loading, failure }

final class BooksViewState extends Equatable {
  const BooksViewState({
    this.status = BooksViewStatus.initial,
    this.books = const <Book>[],
    this.hasReachedMax = false,
    this.query = '',
    this.selectedCategories = const <CategoriesEnum>{},
    this.errorMessage,
    this.pageNumber = 1,
  });

  final BooksViewStatus status;
  final List<Book> books;
  final String query;
  final bool hasReachedMax;
  final int pageNumber;
  final Set<CategoriesEnum> selectedCategories;
  final String? errorMessage;

  BooksViewState copyWith({
    BooksViewStatus? status,
    List<Book>? books,
    bool? hasReachedMax,
    int? pageNumber,
    String? query,
    Set<CategoriesEnum>? selectedCategories,
    String? errorMessage,
  }) {
    return BooksViewState(
      status: status ?? this.status,
      books: books ?? this.books,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      pageNumber: pageNumber ?? this.pageNumber,
      query: query ?? this.query,
      selectedCategories: selectedCategories ?? this.selectedCategories,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  String toString() {
    return '''BooksView { status: $status, hasReachedMax: $hasReachedMax, books: ${books.length}, pageNumber: $pageNumber , query: $query, selectedCategories: $selectedCategories, errorMessage: $errorMessage }''';
  }

  @override
  List<Object> get props => [
    status,
    books,
    hasReachedMax,
    pageNumber,
    query,
    selectedCategories,
    errorMessage ?? '',
  ];
}
