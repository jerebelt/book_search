import 'package:book_search/util/constants.dart';
import 'package:book_search/features/books_home/domain/entities/book.dart';
import 'package:material_ui/material_ui.dart';

class LabelsHeader extends StatelessWidget {
  const LabelsHeader({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.only(
          left: kDefaultPadding / 2,
          right: 170,
          top: kDefaultPadding / 2,
        ),
        constraints: const BoxConstraints(minHeight: 20),
        child: Column(
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                for (final category in book.categories)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      category.trim(),
                      style: theme.textTheme.labelMedium!.copyWith(
                        color: theme.colorScheme.onSecondaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            // SizedBox(height: kDefaultPadding / 2),
            // book.rating != 0
            //     ? Text(
            //         'Rating: ${book.rating}',
            //         style: theme.textTheme.titleMedium!.copyWith(
            //           color: theme.colorScheme.onSecondaryContainer,
            //           fontWeight: FontWeight.bold,
            //         ),
            //       )
            //     : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
