import 'package:book_search/features/books_home/presentation/bloc/books_view_bloc.dart';
import 'package:book_search/core/util/constants.dart';
import 'package:book_search/features/books_home/presentation/widget/books_grid.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(),
      body: BlocProvider(
        create: (_) => BooksViewBloc()..add(const BooksQueryChanged('')),
        child: BooksGrid(),
      ),
    );
  }

  AppBar buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(onPressed: () {}, icon: Icon(Icons.arrow_back)),
      actions: [
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.search, color: kTextColor),
        ),
        SizedBox(width: kDefaultPadding / 2),
      ],
    );
  }
}
