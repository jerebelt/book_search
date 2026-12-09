import 'package:book_search/features/books_home/domain/entities/book.dart';
import 'package:book_search/features/books_home/presentation/bloc/books_view_bloc.dart';
import 'package:book_search/core/util/constants.dart';
import 'package:book_search/features/book_detail/presentation/screens/details_screen.dart';
import 'package:book_search/features/books_home/presentation/widget/book_search_bar.dart';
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
    controller = ScrollController();

    controller.addListener(() {
      if (!controller.hasClients) return;

      final maxScroll = controller.position.maxScrollExtent;
      final currentScroll = controller.position.pixels;

      if (currentScroll >= maxScroll - 300) {
        context.read<BooksViewBloc>().add(const BooksNextPageFetched());
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  late final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BooksViewBloc, BooksViewState>(
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
          //   child: Text(
          //     "Terror",
          //     style: Theme.of(context).textTheme.headlineMedium!
          //         .copyWith(fontWeight: FontWeight.bold),
          //   ),
          // ),
          BookSearchBar(),
          CategoriesFilter<CategoriesEnum>(
            values: CategoriesEnum.values,
            labelBuilder: (category) => category.name,
            initialCategories: [...state.selectedCategories],
            onValueChanged: (category) {
              context.read<BooksViewBloc>().add(BooksCategoryToggled(category));
            },
          ),
          Expanded(
            child:
                state.status == BooksViewStatus.initial ||
                    state.status == BooksViewStatus.loading
                ? Center(child: CircularProgressIndicator())
                : Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: kDefaultPadding,
                    ),
                    child: GridView.builder(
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
                          key: ValueKey(state.books[index].id),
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
        ],
      ),
    );
  }
}
