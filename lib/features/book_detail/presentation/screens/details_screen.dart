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
      backgroundColor: theme.colorScheme.surface,
      body: Details(book: book),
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
    );
  }
}
