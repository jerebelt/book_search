import 'package:book_search/core/domain/entities/book.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecases/get_favorite_books.dart';
import '../../domain/usecases/toggle_favorite.dart';
import '../../domain/usecases/use_case.dart';
import 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  UserCubit(this._getFavoriteBooks, this._toggleFavorite)
    : super(const UserState());

  final GetFavoriteBooksUseCase _getFavoriteBooks;
  final ToggleFavoriteUseCase _toggleFavorite;

  Future<void> loadSavedBooks() async {
    emit(state.copyWith(status: UserStatus.loading, clearError: true));

    final result = await _getFavoriteBooks(const NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: UserStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (books) => emit(
        state.copyWith(
          savedBooks: books,
          status: UserStatus.success,
          clearError: true,
        ),
      ),
    );
  }

  Future<void> toggleFavorite(Book book) async {
    final result = await _toggleFavorite(book);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: UserStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (books) => emit(
        state.copyWith(
          savedBooks: books,
          status: UserStatus.success,
          clearError: true,
        ),
      ),
    );
  }
}
