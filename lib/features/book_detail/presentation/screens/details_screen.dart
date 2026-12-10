import 'package:book_search/features/book_detail/presentation/widgets/details.dart';
import 'package:book_search/features/books_home/domain/entities/book.dart';
import 'package:material_ui/material_ui.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.book, required this.color});

  final Book book;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.primary,
      appBar: buildAppbar(context),
      body: Details(book: book, color: color),
    );
  }

  AppBar buildAppbar(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      backgroundColor: theme.colorScheme.primary,
      elevation: 0,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: Icon(Icons.arrow_back, color: Colors.white),
      ),
      // actions: [
      //   IconButton(
      //     onPressed: () {},
      //     icon: Icon(Icons.search, color: Colors.white),
      //   ),
      //   IconButton(
      //     onPressed: () {},
      //     icon: Icon(Icons.shopping_cart, color: Colors.white),
      //   ),
      // SizedBox(width: kDefaultPadding / 2),
      // ],
    );
  }
}
