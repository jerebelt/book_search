import 'package:book_search/core/presentation/widgets/cover_image.dart';
import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/util/constants.dart';
import 'package:material_ui/material_ui.dart';

class BookTitleWithImage extends StatelessWidget {
  const BookTitleWithImage({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                book.primaryAuthor,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium!.copyWith(
                  color: theme.colorScheme.onPrimary,
                ),
              ),
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.sizeOf(context).width * 0.52,
                    ),
                    child: Text(
                      book.title,
                      style: theme.textTheme.headlineMedium!.copyWith(
                        color: theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: kDefaultPadding / 2),
              Text(
                book.publishYear != null ? '(${book.publishYear})' : '',
                style: theme.textTheme.bodyLarge!.copyWith(
                  color: theme.colorScheme.onSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        Flexible(
          flex: 1,
          child: CoverImage(
            heroTag: 'details-${book.id}',
            imageUrl: book.coverUrl,
          ),
        ),
        // ),
      ],
    );
  }
}
