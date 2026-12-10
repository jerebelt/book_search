import 'package:book_search/features/books_home/domain/entities/book.dart';
import 'package:book_search/core/util/constants.dart';
import 'package:material_ui/material_ui.dart';

class Description extends StatelessWidget {
  const Description({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: kDefaultPadding / 2),
      child: Text(
        book.description ?? 'No description available.',
        style: theme.textTheme.bodyLarge!.copyWith(
          color: theme.colorScheme.onSurface,
        ),
      ),
    );
  }
}
