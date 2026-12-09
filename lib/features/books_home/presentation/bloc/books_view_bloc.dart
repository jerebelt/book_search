import 'dart:async';

import 'package:book_search/core/injection/injector.dart';
import 'package:book_search/features/books_home/domain/entities/book.dart';
import 'package:book_search/features/books_home/domain/repositories/book_search_repository.dart';
import 'package:equatable/equatable.dart';

import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter/foundation.dart';
import 'package:stream_transform/stream_transform.dart';

part 'books_view_event.dart';
part 'books_view_state.dart';

const throttleDuration = Duration(milliseconds: 100);

EventTransformer<E> throttleDroppable<E>(Duration duration) {
  return (events, mapper) {
    return droppable<E>().call(events.throttle(duration), mapper);
  };
}

class BooksViewBloc extends Bloc<BooksViewEvent, BooksViewState> {
  BooksViewBloc()
    : super(const BooksViewState(pageNumber: 1, category: 'horror')) {
    on<BooksViewFetch>(
      _onFetched,
      transformer: throttleDroppable(throttleDuration),
    );
  }
  final BookSearchRepository _bookRepository = getIt<BookSearchRepository>();

  @override
  void onChange(Change<BooksViewState> change) {
    super.onChange(change);
    if (kDebugMode) {
      print(change);
    }
  }

  Future<void> _onFetched(
    BooksViewFetch event,
    Emitter<BooksViewState> emit,
  ) async {
    if (state.hasReachedMax) return;

    try {
      final newPageNumber = state.pageNumber + 1;
      final books = await _bookRepository.getBooks(
        pageNumber: newPageNumber,
        category: state.category,
      );

      if (books.isEmpty) {
        return emit(state.copyWith(hasReachedMax: true));
      }

      emit(
        state.copyWith(
          status: BooksViewStatus.success,
          books: [...state.books, ...books],
          pageNumber: newPageNumber,
        ),
      );
    } catch (e, s) {
      if (kDebugMode) {
        print([e.toString(), s]);
      }
      emit(state.copyWith(status: BooksViewStatus.failure));
    }
  }
}
