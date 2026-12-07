import 'package:book_search/features/books_home/domain/entities/book.dart';
import 'package:book_search/features/books_home/presentation/bloc/books_view_bloc.dart';
import 'package:book_search/core/util/constants.dart';
import 'package:book_search/features/book_detail/presentation/screens/details_screen.dart';
import 'package:book_search/features/books_home/presentation/widget/categories.dart';
import 'package:book_search/features/books_home/presentation/widget/item_card.dart';
import 'package:book_search/core/util/randomizer_color.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class BooksGrid extends StatefulWidget {
  const new({super.key});

  @override
  State<BooksGrid> createState() => _BooksGridState();
}

class _BooksGridState extends State<BooksGrid> {
  @override
  void initState() {
    super.initState();
    // WidgetsBinding.instance.addPostFrameCallback(
    //   (_) async => await context.read<BookViewModel>().fetchBooks(),
    // );
    controller = ScrollController();

    controller.addListener(() {
      if (!controller.hasClients) return;

      final maxScroll = controller.position.maxScrollExtent;
      final currentScroll = controller.position.pixels;

      if (currentScroll >= maxScroll - 300) {
        context.read<BooksViewBloc>().add(BooksViewFetch());
        // context.read<BookViewModel>().fetchBooks();
      }
    });
  }

  @override
  void dispose() {
    controller.dispose(); // Importante para evitar fugas de memoria
    super.dispose();
  }

  // int _currentPage = 1;
  // bool _isLoadingMore = false;
  // bool _hastMore = true;
  late final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
          child: Text(
            "Terror",
            style: Theme.of(context).textTheme.headlineMedium!
                .copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        CategoriesFilter<CategoriesEnum>(
          values: CategoriesEnum.values,
          labelBuilder: (category) => category.name,
          initialCategories: [CategoriesEnum.terror],
          onCategoriesSelected: (selected) {
            // Aquí puedes manejar las categorías seleccionadas
          },
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
            child: BlocBuilder<BooksViewBloc, BooksViewState>(
              builder: (context, state) =>
                  state.status == BooksViewStatus.initial
                  ? Center(child: CircularProgressIndicator())
                  : GridView.builder(
                      itemCount: state.books.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.75,
                        mainAxisSpacing: kDefaultPadding,
                        crossAxisSpacing: kDefaultPadding,
                      ),
                      controller: controller,
                      itemBuilder: (context, index) {
                        final color = randomizeColor();
                        return ItemCard(
                          key: ValueKey(state.books[index].key),
                          book: state.books[index],
                          color: color,
                          press: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailsScreen(
                                book: state.books[index],
                                color: color,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
