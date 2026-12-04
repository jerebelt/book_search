part of 'books_view_bloc.dart';

sealed class BooksViewEvent extends Equatable {
  @override
  List<Object> get props => [];
}

final class BooksViewFetch extends BooksViewEvent;
