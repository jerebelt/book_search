import 'dart:async';

import 'package:book_search/core/injection/injector.dart';
import 'package:book_search/core/network/network_exceptions.dart';
import 'package:book_search/features/books_home/domain/entities/book.dart';
import 'package:book_search/features/books_home/domain/repositories/book_search_repository.dart';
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
  final BookSearchRepository _bookRepository = getIt<BookSearchRepository>();

  BooksViewBloc() : super(const BooksViewState()) {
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
    try {
      final catagoriesParam = state.selectedCategories
          .map((c) => c.name.toLowerCase())
          .toList();

      final newBooks = await _bookRepository.getBooks(
        query: state.query,
        categories: catagoriesParam,
        pageNumber: page,
      );

      emit(
        state.copyWith(
          status: BooksViewStatus.success,
          books: isNextPage ? [...state.books, ...newBooks] : newBooks,
          pageNumber: page,
          hasReachedMax: newBooks.isEmpty,
        ),
      );
    } on NetworkException catch (e) {
      emit(
        state.copyWith(
          status: BooksViewStatus.failure,
          errorMessage: e.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: BooksViewStatus.failure,
          errorMessage: 'Ocurrió un error inesperado al cargar los libros',
        ),
      );
    }
  }
}
