import 'package:book_search/features/books_home/domain/entities/book.dart';
import 'package:book_search/core/util/constants.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

class BookTitleWithImage extends StatelessWidget {
  const BookTitleWithImage({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding / 2),
      child: Row(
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
                  style: theme.textTheme.bodyMedium!.copyWith(
                    color: theme.colorScheme.onPrimary,
                  ),
                ),
                Text(
                  book.title,
                  style: theme.textTheme.headlineMedium!.copyWith(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.bold,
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
            child: book.coverUrl != null
                ? Hero(
                    tag: book.id,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: CachedNetworkImage(
                        fit: BoxFit.cover,
                        memCacheWidth: 350,
                        imageUrl: book.coverUrl!,
                        fadeInDuration: const Duration(milliseconds: 200),
                        placeholder: (_, _) => _BookCoverPlaceholder(
                          title: book.title,
                          author: book.primaryAuthor,
                          isLoading: true,
                        ),
                        errorListener: (error) {
                          debugPrint(
                            '❌ ERROR IMAGEN (${book.title}): $error | URL: ${book.coverUrl}',
                          );
                        },
                        errorWidget: (_, _, _) => _BookCoverPlaceholder(
                          title: book.title,
                          author: book.primaryAuthor,
                        ),
                      ),
                    ),
                  )
                : _BookCoverPlaceholder(
                    title: book.title,
                    author: book.primaryAuthor,
                  ),
          ),
          // ),
        ],
      ),
    );
  }
}

// TODO: refactor this to an special widget
class _BookCoverPlaceholder extends StatelessWidget {
  final String title;
  final String author;
  final bool isLoading;

  const _BookCoverPlaceholder({
    required this.title,
    required this.author,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2 / 3,
      child: Container(
        padding: const EdgeInsets.all(12),
        constraints: const BoxConstraints(minHeight: 100, minWidth: 80),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blueGrey.shade800, Colors.blueGrey.shade900],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            if (isLoading)
              const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white54,
                ),
              )
            else
              Text(
                author,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white70, fontSize: 11),
              ),
          ],
        ),
      ),
    );
  }
}
