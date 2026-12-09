import 'package:book_search/features/books_home/presentation/bloc/books_view_bloc.dart';
import 'package:book_search/core/util/constants.dart';
import 'package:book_search/features/books_home/presentation/widget/book_search_bar.dart';
import 'package:book_search/features/books_home/presentation/widget/books_grid.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: buildAppBar(),
      body: SafeArea(
        child: BlocProvider(
          create: (_) => BooksViewBloc()..add(const BooksQueryChanged('')),
          child: const BooksGrid(),
        ),
      ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      // actions: [BookSearchBar()],
    );
  }
}
