import 'dart:async';

import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/features/books_search/domain/usecases/search_books.dart';
import 'package:equatable/equatable.dart';

import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:stream_transform/stream_transform.dart';

part 'books_view_event.dart';
part 'books_view_state.dart';

const throttleDuration = Duration(milliseconds: 100);

EventTransformer<E> _throttleDroppable<E>(Duration duration) {
  return (events, mapper) {
    return droppable<E>().call(events.throttle(duration), mapper);
  };
}

EventTransformer<E> _debounceRestartable<E>(Duration duration) {
  return (events, mapper) =>
      restartable<E>().call(events.debounce(duration), mapper);
}

class BooksViewBloc extends Bloc<BooksViewEvent, BooksViewState> {
  BooksViewBloc(this._searchBooks) : super(const BooksViewState()) {
    on<BooksQueryChanged>(
      _onQueryChanged,
      transformer: _debounceRestartable(const Duration(milliseconds: 500)),
    );

    on<BooksCategoryToggled>(_onCategoryToggled, transformer: restartable());

    on<BooksNextPageFetched>(
      _onNextPageFetched,
      transformer: _throttleDroppable(const Duration(milliseconds: 100)),
    );
  }

  final SearchBooksUseCase _searchBooks;

  Future<void> _onQueryChanged(
    BooksQueryChanged event,
    Emitter<BooksViewState> emit,
  ) async {
    if (event.query == state.query && state.status != BooksViewStatus.initial) {
      return;
    }

    emit(
      state.copyWith(
        status: BooksViewStatus.loading,
        query: event.query,
        pageNumber: 1,
        books: [],
        hasReachedMax: false,
      ),
    );

    await _fetchBooks(emit, page: 1, isNextPage: false);
  }

  Future<void> _onCategoryToggled(
    BooksCategoryToggled event,
    Emitter<BooksViewState> emit,
  ) async {
    final updatedCategories = Set<CategoriesEnum>.from(
      state.selectedCategories,
    );

    if (updatedCategories.contains(event.category)) {
      updatedCategories.remove(event.category);
    } else {
      updatedCategories.add(event.category);
    }

    emit(
      state.copyWith(
        status: BooksViewStatus.loading,
        selectedCategories: updatedCategories,
        pageNumber: 1,
        books: [],
        hasReachedMax: false,
      ),
    );

    await _fetchBooks(emit, page: 1, isNextPage: false);
  }

  Future<void> _onNextPageFetched(
    BooksNextPageFetched event,
    Emitter<BooksViewState> emit,
  ) async {
    if (state.hasReachedMax || state.status == BooksViewStatus.loading) return;

    final nextPage = state.pageNumber + 1;
    await _fetchBooks(emit, page: nextPage, isNextPage: true);
  }

  Future<void> _fetchBooks(
    Emitter<BooksViewState> emit, {
    required int page,
    required bool isNextPage,
  }) async {
    final result = await _searchBooks(
      SearchBooksParams(
        query: state.query,
        categories: state.selectedCategories.toList(),
        pageNumber: page,
      ),
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: BooksViewStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (newBooks) => emit(
        state.copyWith(
          status: BooksViewStatus.success,
          books: isNextPage ? [...state.books, ...newBooks] : newBooks,
          pageNumber: page,
          hasReachedMax: newBooks.isEmpty,
        ),
      ),
    );
  }
}
