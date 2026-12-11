import 'package:book_search/core/data/user_local_datasource.dart';
import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/injection/injector.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  final UserLocalDataSource localDataSource = getIt.get<UserLocalDataSource>();

  UserCubit() : super(const UserState());

  // Carga los libros guardados desde memoria al iniciar la app
  void loadSavedBooks() async {
    final books = await localDataSource.getSavedBooks();
    emit(state.copyWith(savedBooks: books));
  }

  // Agrega o quita el libro de favoritos y lo persiste en disco
  Future<void> toggleFavorite(Book book) async {
    final currentList = List<Book>.of(state.savedBooks);
    final exists = currentList.any((b) => b.id == book.id);

    if (exists) {
      currentList.removeWhere((b) => b.id == book.id);
    } else {
      currentList.insert(0, book);
    }

    emit(state.copyWith(savedBooks: currentList));
    await localDataSource.saveBooks(currentList);
  }
}
