import 'package:book_search/util/constants.dart';
import 'package:book_search/core/domain/entities/book.dart';
import 'package:book_search/features/books_search/presentation/widget/detail_sliver_header.dart';
import 'package:book_search/features/books_search/presentation/widget/detail_description.dart';
import 'package:book_search/features/books_search/presentation/widget/detail_labels_header.dart';
import 'package:material_ui/material_ui.dart';

class Details extends StatelessWidget {
  final Book book;

  const Details({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final padding = MediaQuery.paddingOf(context);

    return CustomScrollView(
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        BookSliverHeader(book: book),

        SliverToBoxAdapter(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: size.height - kToolbarHeight - padding.top,
            ),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                kDefaultPadding,
                4,
                kDefaultPadding,
                padding.bottom,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LabelsHeader(book: book),
                  const SizedBox(height: kDefaultPadding),
                  Description(book: book),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
