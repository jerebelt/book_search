import 'dart:async';

import 'package:book_search/core/di/injector.dart';
import 'package:book_search/features/books_search/data/services/open_library_service.dart';
import 'package:book_search/features/books_search/domain/entities/book.dart';
import 'package:book_search/features/books_search/domain/repositories/book_search_repository.dart';
import 'package:equatable/equatable.dart';

import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter/foundation.dart';
import 'package:stream_transform/stream_transform.dart';

part 'search_event.dart';
part 'search_state.dart';

const throttleDuration = Duration(milliseconds: 100);

EventTransformer<E> throttleDroppable<E>(Duration duration) {
  return (events, mapper) {
    return droppable<E>().call(events.throttle(duration), mapper);
  };
}

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc() : super(const SearchState(pageNumber: 1, category: 'horror')) {
    on<SearchFetch>(
      _onFetched,
      transformer: throttleDroppable(throttleDuration),
    );
  }
  final BookSearchRepository _bookRepository = getIt<BookSearchRepository>();

  @override
  void onChange(Change<SearchState> change) {
    super.onChange(change);
    if (kDebugMode) {
      print(change);
    }
  }

  Future<void> _onFetched(SearchFetch event, Emitter<SearchState> emit) async {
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
          status: SearchStatus.success,
          books: [...state.books, ...books],
          pageNumber: newPageNumber,
        ),
      );
    } catch (_) {
      emit(state.copyWith(status: SearchStatus.failure));
    }
  }
}
