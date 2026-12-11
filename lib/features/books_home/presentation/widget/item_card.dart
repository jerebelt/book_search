import 'package:book_search/core/presentation/widgets/cover_image.dart';
import 'package:book_search/features/books_home/domain/entities/book.dart';
import 'package:book_search/util/constants.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

class ItemCard extends StatelessWidget {
  final Book book;
  final Function() press;
  final Color color;

  const ItemCard({
    super.key,
    required this.book,
    required this.press,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: press,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CoverImage(heroTag: book.id, imageUrl: book.coverUrl),

          SizedBox(height: kDefaultPadding / 2),
          Text(
            book.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              height: 1.2,
            ),
          ),
          SizedBox(height: kDefaultPadding / 2),
        ],
      ),
    );
  }
}
