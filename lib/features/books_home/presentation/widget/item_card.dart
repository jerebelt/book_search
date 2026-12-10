import 'package:book_search/features/books_home/domain/entities/book.dart';
import 'package:book_search/core/util/constants.dart';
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
    return GestureDetector(
      onTap: press,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade900,
                  border: Border.all(
                    color: Colors.black.withValues(alpha: 0.08),
                  ),
                ),
                child: book.coverUrl != null
                    ? Hero(
                        tag: book.id,
                        child: CachedNetworkImage(
                          imageUrl: book.coverUrl!,
                          fit: BoxFit.cover,
                          memCacheWidth: 350,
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
                      )
                    : _BookCoverPlaceholder(
                        title: book.title,
                        author: book.primaryAuthor,
                      ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: kDefaultPadding / 4),
            child: Text(book.title, style: TextStyle(color: Colors.black)),
          ),
          Text("", style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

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
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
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
    );
  }
}
