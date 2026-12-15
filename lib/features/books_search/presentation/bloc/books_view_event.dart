part of 'books_view_bloc.dart';

sealed class BooksViewEvent extends Equatable {
  const BooksViewEvent();
  @override
  List<Object?> get props => [];
}

class BooksQueryChanged extends BooksViewEvent {
  final String query;
  const BooksQueryChanged(this.query);

  @override
  List<Object?> get props => [query];
}

class BooksCategoryToggled extends BooksViewEvent {
  final CategoriesEnum category;
  const BooksCategoryToggled(this.category);

  @override
  List<Object?> get props => [category];
}

class BooksNextPageFetched extends BooksViewEvent {
  const BooksNextPageFetched();
}
