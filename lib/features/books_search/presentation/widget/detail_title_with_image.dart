import 'package:book_search/core/presentation/widgets/cover_image.dart';
import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/features/books_search/presentation/bloc/books_view_bloc.dart';
import 'package:book_search/util/constants.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class BookTitleWithImage extends StatelessWidget {
  const BookTitleWithImage({
    super.key,
    required this.book,
  });

  final Book book;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authorLinkColor = theme.colorScheme.onPrimaryContainer;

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
              Wrap(
                spacing: kDefaultPadding / 2,
                runSpacing: kDefaultPadding / 4,
                children: book.authors.isEmpty
                    ? [
                        Text(
                          book.primaryAuthor,
                          style: theme.textTheme.bodyMedium!.copyWith(
                            color: theme.colorScheme.onPrimary,
                          ),
                        ),
                      ]
                    : book.authors
                          .map(
                            (author) => Semantics(
                              button: true,
                              label: 'Buscar por el autor $author',
                              child: InkWell(
                                onTap: () {
                                  context.read<BooksViewBloc>().add(
                                    BooksQueryChanged(author),
                                  );
                                  Navigator.of(context).pop();
                                },
                                borderRadius: BorderRadius.circular(8),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 4,
                                    horizontal: 2,
                                  ),
                                  child: Text(
                                    author,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.bodyMedium!.copyWith(
                                      color: authorLinkColor,
                                      decoration: TextDecoration.underline,
                                      decorationColor: authorLinkColor,
                                      decorationThickness: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          )
                          .toList(),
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
          child: CoverImage(heroTag: book.id, imageUrl: book.coverUrl),
        ),
      ],
    );
  }
}
