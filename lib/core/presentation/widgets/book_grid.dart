import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/features/book_detail/presentation/screens/details_screen.dart';
import 'package:book_search/features/books_search/presentation/widget/item_card.dart';
import 'package:book_search/util/constants.dart';
import 'package:book_search/util/randomizer_color.dart';
import 'package:material_ui/material_ui.dart';

class BooksGridView extends StatelessWidget {
  final List<Book> books;
  final String heroPrefix;
  final ScrollController? controller;

  const BooksGridView({
    super.key,
    required this.books,
    required this.heroPrefix,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
      child: GridView.builder(
        controller: controller,
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        itemCount: books.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.54,
          mainAxisSpacing: 20,
          crossAxisSpacing: 16,
        ),
        itemBuilder: (context, index) {
          final book = books[index];
          final color = randomizeColor();
          final heroTag = '${heroPrefix}_${book.id}';

          return ItemCard(
            key: ValueKey(heroTag),
            book: book,
            heroTag: 'heroPrefix-${book.id}',
            press: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailsScreen(
                  book: book,
                  // heroTag: heroTag,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
