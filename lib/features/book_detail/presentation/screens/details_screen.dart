import 'package:book_search/features/book_detail/presentation/widgets/details.dart';
import 'package:book_search/core/domain/entities/book.dart';
import 'package:material_ui/material_ui.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.book});

  final Book book;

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
        icon: Icon(Icons.arrow_back, color: theme.colorScheme.onPrimary),
      ),
    );
  }
}
